#!/usr/bin/env python3
"""Generate CydiaIcon.png with only the Python standard library."""
import struct, zlib

W = H = 180
px = bytearray()
for y in range(H):
    px.append(0)
    for x in range(W):
        r, g, b = 11, 20, 13
        # notch
        if 25 <= x <= 155 and y <= 52 and not (y > 28 and (x < 25 + (y - 28) or x > 155 - (y - 28))):
            r, g, b = 0, 0, 0
            if y >= 50 or x in (25, 155):
                r, g, b = 29, 185, 84
        # speaker + camera
        if 72 <= x <= 108 and 22 <= y <= 28:
            r, g, b = 40, 42, 46
        if (x - 134) ** 2 + (y - 25) ** 2 <= 36:
            r, g, b = 13, 21, 38
        # Z
        if 65 <= x <= 115 and 80 <= y <= 140:
            if y < 92 or y > 128 or abs((x - 65) - (140 - y) * 50 / 60) < 7:
                r, g, b = 29, 185, 84
        px += bytes((r, g, b))

def chunk(tag, data):
    c = struct.pack(">I", len(data)) + tag + data
    return c + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)

png = b"\x89PNG\r\n\x1a\n"
png += chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0))
png += chunk(b"IDAT", zlib.compress(bytes(px), 9))
png += chunk(b"IEND", b"")
open("CydiaIcon.png", "wb").write(png)
print("CydiaIcon.png written")
