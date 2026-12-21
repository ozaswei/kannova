package com.kannova.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import java.net.InetAddress;
import java.nio.ByteBuffer;
import java.security.KeyStore;
import java.util.Arrays;
import java.util.Base64;
import java.util.concurrent.atomic.AtomicLong;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

/**
 * One remembered peer for each role. Never export this private preference store.
 * The TV stores only a digest. The controller token is encrypted with a
 * non-exportable Android Keystore key. Clearing a role invalidates in-flight saves.
 */
final class AirVault {
    private static final String ALIAS = "com.kannova.app.air.saved.v1";
    private static final String TV = "phoneDigest", PHONE = "savedTv";
    private static final AtomicLong TV_EPOCH = new AtomicLong(), PHONE_EPOCH = new AtomicLong();
    private final long tvEpoch = TV_EPOCH.get(), phoneEpoch = PHONE_EPOCH.get();
    private final SharedPreferences prefs;
    private String priorPhone, pendingPhone;

    AirVault(Context context) {
        prefs = context.getApplicationContext().getSharedPreferences("kannova_air_private",Context.MODE_PRIVATE);
    }
    boolean has(boolean asTV) { return prefs.contains(asTV ? TV : PHONE); }

    void forget(boolean asTV) {
        synchronized (AirVault.class) {
            (asTV ? TV_EPOCH : PHONE_EPOCH).incrementAndGet();
            prefs.edit().remove(asTV ? TV : PHONE).apply();
        }
    }

    byte[] loadTv() {
        String value = prefs.getString(TV,null);
        if (value==null || tvEpoch!=TV_EPOCH.get()) return null;
        try {
            byte[] digest = Base64.getDecoder().decode(value);
            return digest.length==32 ? digest : null;
        } catch (IllegalArgumentException malformed) { return null; }
    }

    boolean saveTv(byte[] digest) {
        if (digest==null || digest.length!=32) return false;
        return save(true, Base64.getEncoder().encodeToString(digest));
    }
    private boolean save(boolean tv, String value) {
        synchronized (AirVault.class) {
            if (tv ? tvEpoch != TV_EPOCH.get() : phoneEpoch != PHONE_EPOCH.get()) return false;
            String key = tv ? TV : PHONE;
            String prior = prefs.getString(key,null);
            if (!prefs.edit().putString(key,value).commit()) {
                // Failed commits can still mutate the in-memory preference map.
                prefs.edit().putString(key,prior).apply();
                return false;
            }
            if (!tv) { priorPhone=prior; pendingPhone=value; }
            return true;
        }
    }

    // A failed second half of a pairing must not discard a previously working TV.
    void rollbackPhone() {
        synchronized (AirVault.class) {
            if (pendingPhone!=null && phoneEpoch==PHONE_EPOCH.get()
                    && pendingPhone.equals(prefs.getString(PHONE,null)))
                prefs.edit().putString(PHONE,priorPhone).commit();
            priorPhone=null;
            pendingPhone=null;
        }
    }

    private static synchronized SecretKey wrappingKey(boolean create) throws Exception {
        KeyStore store = KeyStore.getInstance("AndroidKeyStore");
        store.load(null);
        SecretKey k = (SecretKey)store.getKey(ALIAS,null);
        if (k!=null || !create) return k;
        KeyGenerator generator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES,"AndroidKeyStore");
        generator.init(new KeyGenParameterSpec.Builder(ALIAS,KeyProperties.PURPOSE_ENCRYPT | KeyProperties.PURPOSE_DECRYPT)
                .setKeySize(256).setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE).build());
        return generator.generateKey();
    }

    boolean savePhone(AirLinkProtocol.Ticket t) throws Exception {
        if (t.token.length!=32 || t.pin.length!=32 || !t.address.isSiteLocalAddress()
                || t.address.getAddress().length!=4 || t.port<1024 || t.port>65535) return false;
        byte[] bytes = ByteBuffer.allocate(70).put(t.address.getAddress()).putShort((short)t.port)
                .put(t.pin).put(t.token).array();
        try {
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(Cipher.ENCRYPT_MODE,wrappingKey(true));
            byte[] iv = cipher.getIV();
            if (iv.length!=12) return false;
            byte[] data = cipher.doFinal(bytes);
            return save(false,Base64.getEncoder().encodeToString(
                    ByteBuffer.allocate(iv.length+data.length).put(iv).put(data).array()));
        } finally { Arrays.fill(bytes,(byte)0); }
    }

    AirLinkProtocol.Ticket loadPhone() throws Exception {
        String raw = prefs.getString(PHONE,null);
        if (raw==null || phoneEpoch!=PHONE_EPOCH.get()) return null;
        byte[] all = Base64.getDecoder().decode(raw);
        SecretKey key = wrappingKey(false);
        if (key==null || all.length!=98) return null;
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.DECRYPT_MODE,key,new GCMParameterSpec(128,all,0,12));
        byte[] bytes = cipher.doFinal(all,12,all.length-12);
        try {
            InetAddress ip = InetAddress.getByAddress(Arrays.copyOf(bytes,4));
            int port = ByteBuffer.wrap(bytes).getShort(4) & 65535;
            if (!ip.isSiteLocalAddress() || port<1024 || phoneEpoch!=PHONE_EPOCH.get()) return null;
            return new AirLinkProtocol.Ticket(ip,port,Arrays.copyOfRange(bytes,6,38),Arrays.copyOfRange(bytes,38,70));
        } finally { Arrays.fill(bytes,(byte)0); }
    }
}
