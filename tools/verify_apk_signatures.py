#!/usr/bin/env python3
"""Independent APK Signature Scheme v2/v3 verifier for Kannova's RSA builds.
Requires Python cryptography. This is a second check, not a replacement for
Android SDK apksigner. Rejects unsupported signature algorithms/signer rotation.
No credentials, no signing capabilities.
"""
import argparse
import hashlib
import mmap
import struct
import sys
from pathlib import Path

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding, rsa

MAGIC = b"APK Sig Block 42"
SCHEMES = {0x7109871A: "v2", 0xF05368C0: "v3"}
CHUNK = 1024 * 1024
# APK signature algorithm ID -> chunk hash, signing padding.
RSA_ALGORITHMS = {
    0x0101: ("sha256", "pss"),
    0x0102: ("sha512", "pss"),
    0x0103: ("sha256", "pkcs1"),
    0x0104: ("sha512", "pkcs1"),
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def unpack_at(fmt, data, offset):
    require(0 <= offset <= len(data) - struct.calcsize(fmt), "Truncated field")
    return struct.unpack_from(fmt, data, offset)[0]


def lp(data, offset=0):
    """Read little-endian uint32 length-prefixed data."""
    length = unpack_at("<I", data, offset)
    end = offset + 4 + length
    require(end <= len(data), "Truncated length-prefixed field")
    return data[offset + 4:end], end


def records(data):
    off = 0
    while off < len(data):
        item, off = lp(data, off)
        yield item
    require(off == len(data), "Trailing sequence data")


def parse_records(data):
    out = {}
    for item in records(data):
        algorithm = unpack_at("<I", item, 0)
        content, end = lp(item, 4)
        require(end == len(item), "Invalid digest or signature record")
        require(algorithm not in out, "Duplicate algorithm record")
        out[algorithm] = content
    require(out, "Empty digest or signature sequence")
    return out


def find_eocd(data):
    # EOCD plus up to 65535 bytes of comment, no Zip64/multi-disk support.
    search_end = len(data) - 18
    search_start = max(0, len(data) - 22 - 65535)
    while search_end >= search_start + 4:
        i = data.rfind(b"PK\x05\x06", search_start, search_end)
        if i < 0:
            break
        if i + 22 <= len(data) and i + 22 + unpack_at("<H", data, i + 20) == len(data):
            require(unpack_at("<I", data, i + 4) == 0, "Multi-disk archive unsupported")
            require(unpack_at("<H", data, i + 8) == unpack_at("<H", data, i + 10), "Multi-disk entries")
            cd_size = unpack_at("<I", data, i + 12)
            cd_offset = unpack_at("<I", data, i + 16)
            require(cd_size + cd_offset == i, "Central directory bounds mismatch")
            return i, cd_offset
        search_end = i
    raise ValueError("ZIP end of central directory missing")


def read_signing_block(data, central):
    require(central >= 32 and data[central-16:central] == MAGIC, "APK signing block missing")
    blocksize = unpack_at("<Q", data, central-24)
    start = central - blocksize - 8
    require(blocksize >= 24 and start >= 0, "Invalid APK signing block size")
    require(unpack_at("<Q", data, start) == blocksize, "APK signing block sizes differ")
    off = start + 8
    pairs = {}
    while off < central - 24:
        size = unpack_at("<Q", data, off)
        require(size >= 4 and off + 8 + size <= central - 24, "APK signing block entry truncated")
        tag = unpack_at("<I", data, off + 8)
        require(tag not in pairs, f"Duplicate signing block ID {tag:x}")
        pairs[tag] = data[off+12:off+8+size]
        off += 8 + size
    require(off == central - 24, "APK signing block entries malformed")
    return start, pairs


def digest_sections(data, start, central, eocd, algo):
    # Android's signature digest treats EOCD CD offset as signing block start.
    end = bytearray(data[eocd:])
    struct.pack_into("<I", end, 16, start)
    count = 0
    chunk_hashes = []
    for source, lo, hi in ((data, 0, start), (data, central, eocd), (end, 0, len(end))):
        for off in range(lo, hi, CHUNK):
            part = source[off:min(hi, off + CHUNK)]
            h = hashlib.new(algo)
            h.update(b"\xA5" + struct.pack("<I", len(part)))
            h.update(part)
            chunk_hashes.append(h.digest())
            count += 1
    root = hashlib.new(algo)
    root.update(b"\x5A" + struct.pack("<I", count))
    for c in chunk_hashes:
        root.update(c)
    return root.digest()


def verify_signer(data, signer, scheme, expected_cert, cache, start, central, eocd):
    signed, off = lp(signer)
    sdk_range = None
    if scheme == "v3":
        sdk_range = (unpack_at("<I", signer, off), unpack_at("<I", signer, off + 4))
        require(sdk_range[0] <= sdk_range[1], "Invalid SDK range")
        off += 8
    sigs, off = lp(signer, off)
    pk, off = lp(signer, off)
    require(off == len(signer), "Malformed signer record")
    digest_data, sd = lp(signed)
    cert_data, sd = lp(signed, sd)
    if sdk_range:
        require(sdk_range == (unpack_at("<I", signed, sd), unpack_at("<I", signed, sd + 4)), "Unsigned and signed SDK ranges differ")
        sd += 8
    attrs, sd = lp(signed, sd)
    # Official apksigner pads certain v2 signed records with one zero uint32.
    require(sd == len(signed) or (scheme == "v2" and signed[sd:] == b"\x00" * 4), "Malformed signed-data record")
    # We don't implement proof of rotation. Require precisely one certificate,
    # and pin owner certificate both independently and with official apksigner.
    certificates = list(records(cert_data))
    require(len(certificates) == 1, "Only one certificate per signer supported")
    cert = x509.load_der_x509_certificate(certificates[0])
    fingerprint = cert.fingerprint(hashes.SHA256()).hex()
    require(fingerprint == expected_cert, f"Unexpected certificate SHA-256 {fingerprint}")
    public = cert.public_key()
    require(isinstance(public, rsa.RSAPublicKey), "Only RSA certificate supported")
    require(pk == public.public_bytes(serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo), "Certificate and APK public key differ")
    digests, signatures = parse_records(digest_data), parse_records(sigs)
    require(list(digests) == list(signatures), "Digest/signature algorithm lists differ")
    for algorithm, signature in signatures.items():
        require(algorithm in RSA_ALGORITHMS, f"Unsupported APK signature algorithm {algorithm:#x}")
        hash_name, mode = RSA_ALGORITHMS[algorithm]
        h = hashes.SHA256() if hash_name == "sha256" else hashes.SHA512()
        pad = padding.PSS(mgf=padding.MGF1(h), salt_length=h.digest_size) if mode == "pss" else padding.PKCS1v15()
        public.verify(signature, signed, pad, h)
        if hash_name not in cache:
            cache[hash_name] = digest_sections(data, start, central, eocd, hash_name)
        require(digests[algorithm] == cache[hash_name], f"{scheme} APK content digest mismatch")
    return fingerprint, tuple(signatures), sdk_range


def verify(path, fingerprint):
    with Path(path).open("rb") as f, mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ) as data:
        eocd, central = find_eocd(data)
        start, pairs = read_signing_block(data, central)
        cache = {}
        results = {}
        for tag, scheme in SCHEMES.items():
            require(tag in pairs, f"{scheme} signing block missing")
            signers, off = lp(pairs[tag])
            require(off == len(pairs[tag]), f"{scheme} signer list has trailing bytes")
            signers = list(records(signers))
            require(len(signers) == 1, f"{scheme} expected exactly one signer")
            results[scheme] = verify_signer(data, signers[0], scheme, fingerprint, cache, start, central, eocd)
        return results


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("apk")
    cli.add_argument("--certificate", required=True, help="Expected SHA-256 certificate fingerprint")
    args = cli.parse_args()
    try:
        cert = args.certificate.lower().replace(":", "")
        require(len(cert) == 64, "Certificate SHA-256 needs 64 hex digits")
        for scheme, result in verify(args.apk, cert).items():
            print(f"{scheme}: RSA signatures and full file digest verified; certificate={result[0]}; algorithms={','.join(hex(x) for x in result[1])}; SDK range={result[2]}")
    except Exception as exc:
        print(f"Signature verification failed: {type(exc).__name__}: {exc}", file=sys.stderr)
        sys.exit(1)
