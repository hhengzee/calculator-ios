#!/usr/bin/env python3
"""只用标准库生成 1024x1024 计算器风格 App 图标 PNG。"""
import os
import struct
import zlib

SIZE = 1024
OUT = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "..", "App", "Assets.xcassets", "AppIcon.appiconset", "icon.png",
)


def in_rounded_rect(x, y, x0, y0, x1, y1, r):
    if x < x0 or x > x1 or y < y0 or y > y1:
        return False
    cx = min(max(x, x0 + r), x1 - r)
    cy = min(max(y, y0 + r), y1 - r)
    return (x - cx) ** 2 + (y - cy) ** 2 <= r * r


def in_circle(x, y, cx, cy, r):
    return (x - cx) ** 2 + (y - cy) ** 2 <= r * r


def pixel(x, y):
    # 背景：深灰渐变
    t = y / SIZE
    bg = (int(38 - 14 * t), int(38 - 14 * t), int(42 - 14 * t))
    color = bg

    # 显示屏条
    if in_rounded_rect(x, y, 110, 96, 914, 300, 42):
        color = (214, 222, 210)
    # 显示屏上的数字块（示意）
    for i, (dx, w) in enumerate([(560, 70), (660, 70), (760, 70)]):
        if in_rounded_rect(x, y, dx, 150, dx + w, 246, 14):
            color = (52, 58, 52)

    # 按键格子 4 列 x 4 行
    cols, rows = 4, 4
    area_x0, area_y0, area_x1, area_y1 = 110, 360, 914, 940
    cell_w = (area_x1 - area_x0) / cols
    cell_h = (area_y1 - area_y0) / rows
    radius = min(cell_w, cell_h) * 0.38
    for row in range(rows):
        for col in range(cols):
            cx = area_x0 + cell_w * (col + 0.5)
            cy = area_y0 + cell_h * (row + 0.5)
            if in_circle(x, y, cx, cy, radius):
                if col == cols - 1:
                    color = (245, 149, 10)      # 运算符列橙色
                elif row == 0:
                    color = (165, 165, 165)     # 功能行浅灰
                else:
                    color = (72, 72, 76)        # 数字键深灰
    return color


def write_png(path):
    raw = bytearray()
    for y in range(SIZE):
        raw.append(0)  # filter: none
        for x in range(SIZE):
            raw.extend(pixel(x, y))

    def chunk(tag, data):
        body = tag + data
        return struct.pack(">I", len(data)) + body + struct.pack(
            ">I", zlib.crc32(body) & 0xFFFFFFFF)

    png = b"\x89PNG\r\n\x1a\n"
    png += chunk(b"IHDR", struct.pack(">IIBBBBB", SIZE, SIZE, 8, 2, 0, 0, 0))
    png += chunk(b"IDAT", zlib.compress(bytes(raw), 6))
    png += chunk(b"IEND", b"")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(png)
    print(f"icon written: {path} ({len(png)} bytes)")


if __name__ == "__main__":
    write_png(os.path.normpath(OUT))
