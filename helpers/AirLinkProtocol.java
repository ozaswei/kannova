package com.kannova.app;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.net.Inet4Address;
import java.net.ConnectException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.util.Arrays;
import java.util.Base64;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.Semaphore;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.Executor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.net.SocketFactory;
import javax.net.ssl.KeyManager;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

/** TLS transport shared by explicit QR pairing and foreground saved-peer reconnect. */
abstract class AirLinkProtocol implements Closeable {
    private static final int APPROVAL_MS = 30000;
    static final String HTTPS_PREFIX = "";
    private static final int MAGIC = 1262572033;
    static final int MAX_BYTES = 8192;
    static final String PREFIX = "kannova-edition://pair#";
    private static final int QR_MS = 120000;
    private static final SecureRandom RANDOM = new SecureRandom();
    private static final int TICKET_BYTES = 71;
    private volatile ServerSocket accepting;
    private volatile boolean awaiting;
    private final Executor callbacks;
    // Set only for this authenticated, remembered connection. Never use a
    // device label, IP or merely the presence of a saved ticket for consent.
    volatile String micIdentity417;
    volatile String micName417;
    String temporaryVoice417;
    private void micPair417(byte[] capability) throws GeneralSecurityException {
        micIdentity417=java.util.Base64.getEncoder().encodeToString(hash(hash(capability)));
    }
    private volatile boolean connected;
    private final Listener listener;
    private volatile Socket peer;
    private volatile boolean silent;
    private volatile Thread writer;
    private final AtomicBoolean started = new AtomicBoolean();
    private final AtomicBoolean stopped = new AtomicBoolean();
    private final Semaphore slots = new Semaphore(48);
    private final ArrayBlockingQueue<Integer> decision = new ArrayBlockingQueue<>(1);
    private final ArrayBlockingQueue<byte[]> outbound = new ArrayBlockingQueue<>(16);

    interface Listener {
        void onClosed(String str);

        void onCode(String str);

        void onConnected();

        void onMessage(String str);

        void onRequest(String str);

        default void onVerify(String str) {
        }
    }

    abstract Lan localNetwork() throws Exception;

    abstract String model();

    abstract long now();

    abstract Identity serverIdentity() throws Exception;

    static final class Ticket {
        final InetAddress address;
        final byte[] pin;
        final int port;
        final byte[] token;
        // mDNS is a hint, not a previously saved address. Never scan ports
        // on an address merely suggested by discovery.
        boolean fromDiscovery;

        Ticket(InetAddress inetAddress, int i, byte[] bArr, byte[] bArr2) {
            this.address = inetAddress;
            this.port = i;
            this.pin = bArr;
            this.token = bArr2;
        }

        String uri() {
            return (HTTPS_PREFIX.isEmpty() ? PREFIX : HTTPS_PREFIX) + Base64.getUrlEncoder().withoutPadding().encodeToString(ByteBuffer.allocate(AirLinkProtocol.TICKET_BYTES).put((byte) 1).put(this.address.getAddress()).putShort((short) this.port).put(this.pin).put(this.token).array());
        }

        static Ticket parse(String str) {
            if (str != null && str.length() <= 512) {
                String str2 = AirLinkProtocol.PREFIX;
                if (!str.startsWith(AirLinkProtocol.PREFIX)) {
                    str2 = AirLinkProtocol.HTTPS_PREFIX;
                }
                if (!str2.isEmpty() && str.startsWith(str2)) {
                    String strSubstring = str.substring(str2.length());
                    try {
                        byte[] bArrDecode = Base64.getUrlDecoder().decode(strSubstring);
                        if (bArrDecode.length == AirLinkProtocol.TICKET_BYTES && bArrDecode[0] == 1 && Base64.getUrlEncoder().withoutPadding().encodeToString(bArrDecode).equals(strSubstring)) {
                            InetAddress byAddress = InetAddress.getByAddress(Arrays.copyOfRange(bArrDecode, 1, 5));
                            int i = ByteBuffer.wrap(bArrDecode).getShort(5) & 65535;
                            if (byAddress.isSiteLocalAddress() && i >= 1024) {
                                return new Ticket(byAddress, i, Arrays.copyOfRange(bArrDecode, 7, 39), Arrays.copyOfRange(bArrDecode, 39, AirLinkProtocol.TICKET_BYTES));
                            }
                        }
                    } catch (IllegalArgumentException | UnknownHostException unused) {
                    }
                }
            }
            return null;
        }
    }

    static boolean valid(String str) {
        return Ticket.parse(str) != null;
    }

    static boolean sameLan(InetAddress inetAddress, int i, InetAddress inetAddress2) {
        int i2;
        int i3;
        if ((inetAddress instanceof Inet4Address) && (inetAddress2 instanceof Inet4Address) && inetAddress.isSiteLocalAddress() && inetAddress2.isSiteLocalAddress() && !inetAddress.equals(inetAddress2) && i >= 1 && i <= 31) {
            int i4 = (-1) << (32 - i);
            int i5 = ByteBuffer.wrap(inetAddress.getAddress()).getInt();
            int i6 = ByteBuffer.wrap(inetAddress2.getAddress()).getInt();
            if ((i5 & i4) == (i6 & i4) && (i == 31 || ((i3 = i6 & (i2 = ~i4)) != 0 && i3 != i2))) {
                return true;
            }
        }
        return false;
    }

    static class Lan {
        final InetAddress address;
        final int prefix;
        final SocketFactory sockets;

        Lan(InetAddress inetAddress, int i, SocketFactory socketFactory) {
            this.address = inetAddress;
            this.prefix = i;
            this.sockets = socketFactory;
        }

        boolean allows(InetAddress inetAddress) {
            return AirLinkProtocol.sameLan(this.address, this.prefix, inetAddress);
        }
    }

    static final class Identity {
        final SSLContext context;
        final byte[] pin;

        Identity(KeyManager keyManager, X509Certificate x509Certificate) throws GeneralSecurityException {
            SSLContext sSLContext = SSLContext.getInstance("TLS");
            this.context = sSLContext;
            sSLContext.init(new KeyManager[]{keyManager}, null, AirLinkProtocol.RANDOM);
            this.pin = AirLinkProtocol.fingerprint(x509Certificate);
        }
    }

    static byte[] fingerprint(X509Certificate x509Certificate) throws GeneralSecurityException {
        return MessageDigest.getInstance("SHA-256").digest(x509Certificate.getPublicKey().getEncoded());
    }

    static SSLContext pinnedClient(final byte[] bArr) throws GeneralSecurityException {
        X509TrustManager x509TrustManager = new X509TrustManager() { // from class: com.kannova.app.AirLinkProtocol.1
            @Override // javax.net.ssl.X509TrustManager
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
                throw new CertificateException("Client certificate not supported");
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
                if (x509CertificateArr == null || x509CertificateArr.length == 0) {
                    throw new CertificateException("Missing TV certificate");
                }
                x509CertificateArr[0].checkValidity();
                try {
                    if (!MessageDigest.isEqual(bArr, AirLinkProtocol.fingerprint(x509CertificateArr[0]))) {
                        throw new CertificateException("TV identity mismatch");
                    }
                } catch (GeneralSecurityException e) {
                    throw new CertificateException(e);
                }
            }
        };
        SSLContext sSLContext = SSLContext.getInstance("TLS");
        sSLContext.init(null, new TrustManager[]{x509TrustManager}, RANDOM);
        return sSLContext;
    }

    AirLinkProtocol(Listener listener, Executor executor) {
        this.listener = listener;
        this.callbacks = executor;
    }

    // Device-independent hooks also support exercising the full transport on a JVM.
    abstract void advertise(int port, byte[] digest);
    abstract void stopDiscovery();
    abstract Ticket restore(Lan lan) throws Exception;
    abstract boolean rememberPhone(byte[] digest);
    abstract boolean rememberTv(Ticket ticket) throws Exception;
    abstract void rollbackTv();
    abstract byte[] trusted();

    // Distinct reconnect magic ensures a saved token cannot be interpreted as a QR.
    private static final int PAIR = 0x4b415202, RESUME = 0x4b415203;
    private static final int DENY = 0, ONCE = 1, SAVE = 2;
    static final int PREFERRED_PORT = 42417;
    private static final String EXPIRED = "Pairing expired. Open Air Remote on the receiver again.";

    static byte[] hash(byte[] value) throws GeneralSecurityException {
        return MessageDigest.getInstance("SHA-256").digest(value);
    }

    private void post(Runnable run) {
        callbacks.execute(() -> { if (!stopped.get()) run.run(); });
    }
    void host() { start(true, null, false, false); }
    // Silent listener: no QR capability is generated or accepted while the pairing UI is closed.
    void hostTrusted() { start(true, null, false, true); }
    void join(String uri) { start(false, Ticket.parse(uri), false, false); }
    void reconnect() { start(false, null, true, false); }
    void approve(boolean allow) { approve(allow, false); }
    void approve(boolean allow, boolean remember) {
        if (awaiting && !stopped.get()) decision.offer(!allow ? DENY : remember ? SAVE : ONCE);
    }

    private void start(boolean tv, Ticket ticket, boolean saved, boolean rememberedOnly) {
        if (stopped.get() || !started.compareAndSet(false,true)) return;
        new Thread(() -> {
            String reason = "Air Remote disconnected. Reconnect to your saved device.";
            Ticket target = ticket;
            try {
                Lan lan = localNetwork();
                if (lan == null) {
                    reason = "Use local Wi-Fi or Ethernet on both devices. VPN connections are unsupported.";
                    return;
                }
                if (stopped.get()) return;
                if (tv) receive(lan, rememberedOnly);
                else {
                    if (saved) target = restore(lan);
                    if (target == null || !lan.allows(target.address)) {
                        reason = "Open Kannova on the receiver and use the same local network, or scan a new code.";
                        return;
                    }
                    if (!stopped.get()) connect(lan, target, saved);
                }
            } catch (SocketTimeoutException e) {
                reason = connected ? "Connection lost." : "Pairing timed out. Open Air Remote on the receiver.";
            } catch (SSLException | GeneralSecurityException e) {
                reason = "Could not verify the secure connection. Check device clocks and scan a new code.";
            } catch (Exception e) {
                if (!connected) reason = "Connection unavailable. Open Kannova on the receiver, or scan a new code.";
            } finally {
                if (target != null) Arrays.fill(target.token, (byte)0);
                disconnect(reason);
                release();
            }
        }, "Kannova-AirLink").start();
    }

    boolean send(String json) { return send(json, false); }
    boolean send(String json, boolean discardable) {
        if (!connected || stopped.get() || json == null || json.isEmpty() || json.length()>MAX_BYTES) return false;
        byte[] frame = json.getBytes(StandardCharsets.UTF_8);
        if (frame.length > MAX_BYTES) return false;
        // Check and enqueue atomically across motion and gesture producers.
        // A scroll burst may occupy four of the 16 slots, preserving 12
        // for retained click, key, release and editor commands.
        synchronized(outbound) {
            if (!connected || stopped.get()) return false;
            if (discardable && outbound.size() >= (json.startsWith("{\"op\":\"voice399\"")?1:move(json)?2:4)) return false;
            if (outbound.offer(frame)) return true;
        }
        if (!discardable) disconnect("Network too slow. Please reconnect.");
        return false;
    }

    private static boolean move(String json) {return json.startsWith("{\"op\":\"move\"");}
    private static boolean scroll(String json) {return json.startsWith("{\"op\":\"scroll\"");}

    private static void handshake(SSLSocket socket, int timeout) throws IOException {
        socket.setSoTimeout(timeout);
        socket.setTcpNoDelay(true);
        socket.setKeepAlive(true);
        socket.setEnabledProtocols(Arrays.asList(socket.getSupportedProtocols()).contains("TLSv1.3")
                ? new String[]{"TLSv1.3","TLSv1.2"} : new String[]{"TLSv1.2"});
        socket.startHandshake();
    }

    private void receive(Lan lan, boolean rememberedOnly) throws Exception {
        Identity identity = serverIdentity();
        if (stopped.get()) return;
        byte[] token = rememberedOnly ? null : new byte[32];
        if (token != null) RANDOM.nextBytes(token);
        Timer deadline = rememberedOnly ? null : new Timer("Kannova-PairExpiry", true);
        AtomicBoolean waiting = new AtomicBoolean(true);
        try (ServerSocket server = identity.context.getServerSocketFactory().createServerSocket()) {
            accepting = server;
            if (stopped.get()) return;
            server.setReuseAddress(true);
            try { server.bind(new InetSocketAddress(lan.address, PREFERRED_PORT), 2); }
            catch (java.net.BindException occupied) { server.bind(new InetSocketAddress(lan.address,0),2); }
            byte[] known = trusted();
            if (rememberedOnly && known == null) return;
            if (known != null) advertise(server.getLocalPort(), known);
            long until = rememberedOnly ? Long.MAX_VALUE : now() + QR_MS;
            if (!rememberedOnly) {
                String uri = new Ticket(lan.address, server.getLocalPort(), identity.pin, token).uri();
                deadline.schedule(new TimerTask() {
                    @Override public void run() {
                        if (waiting.compareAndSet(true,false)) disconnect(EXPIRED);
                    }
                }, QR_MS);
                post(() -> listener.onCode(uri));
            }
            while (!stopped.get() && now() < until) {
                server.setSoTimeout(rememberedOnly ? ambientPollMillis() : (int)Math.max(1, until-now()));
                try (SSLSocket socket = (SSLSocket)server.accept()) {
                    peer = socket;
                    if (stopped.get() || !lan.allows(socket.getInetAddress())) continue;
                    DataInputStream in;
                    int version;
                    String name;
                    try {
                        handshake(socket,4500);
                        in = new DataInputStream(new BufferedInputStream(socket.getInputStream()));
                        version = in.readInt();
                        name = authenticate(in, version, token);
                    } catch (IOException invalid) { continue; }
                    if (name == null || stopped.get()) continue;
                    if (now() >= until || !waiting.compareAndSet(true,false)) break;
                    if (deadline != null) deadline.cancel();
                    stopDiscovery();
                    server.close();
                    if (token != null) Arrays.fill(token,(byte)0);
                    int response;
                    if (version == RESUME) {
                        response = ONCE;
                        post(() -> listener.onRequest("Saved • " + name));
                    } else {
                        awaiting = true;
                        post(() -> { if (awaiting) listener.onRequest((version==MAGIC ? "Legacy • " : "New • ") + name); });
                        Integer answer = decision.poll(APPROVAL_MS,TimeUnit.MILLISECONDS);
                        awaiting = false;
                        response = answer==null ? DENY : answer;
                        if (version == MAGIC && response == SAVE) response = ONCE;
                    }
                    if (stopped.get()) return;
                    DataOutputStream out = new DataOutputStream(new BufferedOutputStream(socket.getOutputStream()));
                    if (response == SAVE) {
                        // The QR is never a reusable pairing credential. Issue an independent
                        // random capability over this pinned, explicitly approved TLS channel.
                        byte[] capability = new byte[32];
                        RANDOM.nextBytes(capability);
                        try {
                            out.writeByte(SAVE);
                            out.write(capability);
                            out.flush();
                            socket.setSoTimeout(12000);
                            if (in.readUnsignedByte()!=SAVE || stopped.get() || !rememberPhone(hash(capability))) {
                                disconnect("Could not save pairing. Please scan a new code.");
                                return;
                            }
                            micPair417(capability);
                            response = ONCE;
                        } finally { Arrays.fill(capability,(byte)0); }
                    }
                    out.writeByte(response);
                    out.flush();
                    if (response == DENY) { disconnect("Pairing declined or timed out."); return; }
                    exchange(socket, in, out);
                    return;
                } catch (SocketTimeoutException timeout) {
                    // A trusted-only listener is intentionally long-lived. Periodically
                    // check revocation and network identity; don't create a busy poll.
                    if (!rememberedOnly || server.isClosed()) throw timeout;
                    Lan current = localNetwork();
                    if (trusted() == null || current == null
                            || !lan.address.equals(current.address) || lan.prefix != current.prefix) return;
                } finally { peer=null; }
            }
            if (!stopped.get() && !rememberedOnly) disconnect(EXPIRED);
        } finally {
            if (deadline != null) deadline.cancel();
            if (token != null) Arrays.fill(token,(byte)0);
        }
    }
    // Overridable only by transport host tests to exercise the wake/revocation path.
    int ambientPollMillis() { return 15000; }

    private String authenticate(DataInputStream in, int version, byte[] qr) throws Exception {
        if (version!=PAIR && version!=MAGIC && version!=RESUME) return null;
        if (qr==null && version!=RESUME) return null;
        byte[] presented = new byte[32];
        in.readFully(presented);
        try {
            int code = in.readUnsignedShort();
            int length = in.readUnsignedByte();
            if (code < 1000 || code > 9999 || length > 40) return null;
            byte[] name = new byte[length];
            in.readFully(name);
            // Check current trust immediately before returning authenticated identity,
            // not before the remaining bytes have arrived.
            if (version==RESUME) {
                byte[] known = trusted();
                if (known==null || !MessageDigest.isEqual(known,hash(presented))) return null;
                micPair417(presented);
            } else if (!MessageDigest.isEqual(qr,presented)) return null;
            String label = safeName(new String(name,StandardCharsets.US_ASCII));
            micName417=label;
            return version==RESUME ? label : label+" • "+code;
        } finally { Arrays.fill(presented, (byte)0); }
    }

    static String safeName(String value) {
        if (value==null) return "Phone";
        String name = value.substring(0,Math.min(40,value.length())).replaceAll("[^a-zA-Z0-9 ._()-]","").trim();
        return name.isEmpty()?"Phone":name;
    }

    private void connect(Lan lan, Ticket target, boolean saved) throws Exception {
        SSLContext ssl = pinnedClient(target.pin);
        int port=target.port;
        Socket candidate=lan.sockets.createSocket();
        peer=candidate;
        try {
            if (stopped.get()) return;
            try { candidate.connect(new InetSocketAddress(target.address,port),6000); }
            catch(ConnectException | SocketTimeoutException failed) {
                closeQuietly(candidate);
                // One bounded alternate attempt on the remembered LAN address
                // only. Never retry pin failure, protocol denial or auth error.
                if(!saved || target.fromDiscovery || port==PREFERRED_PORT ||
                        stopped.get() || !lan.allows(target.address))throw failed;
                port=PREFERRED_PORT;
                candidate=lan.sockets.createSocket();
                peer=candidate;
                if(stopped.get())return;
                candidate.connect(new InetSocketAddress(target.address,port),6000);
            }
            try (SSLSocket socket = (SSLSocket)ssl.getSocketFactory().createSocket(candidate,
                    target.address.getHostAddress(),port,true)) {
                handshake(socket,7000);
                DataInputStream in = new DataInputStream(new BufferedInputStream(socket.getInputStream()));
                DataOutputStream out = new DataOutputStream(new BufferedOutputStream(socket.getOutputStream()));
                int code = 1000 + RANDOM.nextInt(9000);
                byte[] name = safeName(model()).getBytes(StandardCharsets.US_ASCII);
                out.writeInt(saved ? RESUME : PAIR);
                if(saved)micPair417(target.token);
                out.write(target.token);
                out.writeShort(code);
                out.writeByte(name.length);
                out.write(name);
                out.flush();
                Arrays.fill(target.token,(byte)0);
                if (!saved) post(() -> listener.onVerify(Integer.toString(code)));
                socket.setSoTimeout(APPROVAL_MS+5000);
                int response = in.readUnsignedByte();
                if (response == SAVE && !saved) {
                    in.readFully(target.token);
                    if (stopped.get()) return;
                    boolean savedOk = rememberTv(target);
                    if(savedOk)micPair417(target.token);
                    Arrays.fill(target.token,(byte)0);
                    boolean confirmed = false;
                    try {
                        out.writeByte(savedOk ? SAVE : DENY);
                        out.flush();
                        if (!savedOk) { disconnect("Could not save receiver. Scan a new code."); return; }
                        response = in.readUnsignedByte();
                        confirmed = response == ONCE;
                    } finally {
                        if (savedOk && !confirmed) rollbackTv();
                    }
                }
                if (response != ONCE) { disconnect("The receiver did not approve pairing."); return; }
                exchange(socket,in,out);
            }
        } finally { closeQuietly(candidate); }
    }

    static String readFrame(DataInputStream in) throws IOException {
        int length = in.readUnsignedShort();
        if (length == 0) return null;
        if (length > MAX_BYTES) throw new IOException("Oversized command");
        byte[] bytes = new byte[length];
        in.readFully(bytes);
        return StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(bytes)).toString();
    }

    private void exchange(SSLSocket socket, DataInputStream in, DataOutputStream out) throws Exception {
        if (stopped.get()) return;
        // Tolerate several missed keepalives on a suspended or heavily loaded controller.
        socket.setSoTimeout(90_000);
        connected = true;
        writer = new Thread(() -> {
            try {
                while (!stopped.get()) {
                    byte[] frame = outbound.poll(8,TimeUnit.SECONDS);
                    out.writeShort(frame == null ? 0 : frame.length);
                    if (frame!=null) out.write(frame);
                    out.flush();
                }
            } catch (IOException | InterruptedException e) { disconnect("Air Remote connection lost."); }
        }, "Kannova-AirSend");
        writer.start();
        post(listener::onConnected);
        long window = now();
        int received = 0;
        while (!stopped.get()) {
            String command = readFrame(in);
            // Backpressure instead of disconnecting a busy Android UI. Button edges,
            // scroll steps and text stay ordered. Never enqueue a long tail of motion.
            if (++received >= 64) {
                long elapsed = now()-window;
                if (elapsed < 200) Thread.sleep(200-elapsed);
                window = now();
                received = 0;
            }
            if (command==null) continue;
            if ((command.startsWith("{\"op\":\"voice399\",\"kind\":\"pcm\"")&&slots.availablePermits()<=46) ||
                    (move(command)&&slots.availablePermits()<=44) ||
                    (scroll(command)&&slots.availablePermits()<=12)) continue;
            while (!stopped.get() && !slots.tryAcquire(1,TimeUnit.SECONDS)) { /* await UI */ }
            if (stopped.get()) break;
            callbacks.execute(() -> {
                try { if(!stopped.get())listener.onMessage(command); }
                finally { slots.release(); }
            });
        }
    }

    @Override public void close() {
        silent=true;
        disconnect("");
        // Release listener port before explicit QR or resumed listener binds again.
        // This closes only the listening socket, not an active TLS stream.
        closeQuietly(accepting);
    }
    private void disconnect(String reason) {
        if (!stopped.compareAndSet(false,true)) return;
        connected=false;
        decision.offer(DENY);
        outbound.clear();
        if (!silent) callbacks.execute(() -> { if (!silent) listener.onClosed(reason); });
        new Thread(this::release, "Kannova-AirClose").start();
    }
    private void release() {
        stopDiscovery();
        Thread sender = writer;
        if (sender!=null) sender.interrupt();
        closeQuietly(accepting);
        closeQuietly(peer);
    }
    private static void closeQuietly(Closeable target) {
        if (target!=null) try { target.close(); } catch (IOException ignored) {}
    }
}
