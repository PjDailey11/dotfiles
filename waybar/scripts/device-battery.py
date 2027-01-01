#!/usr/bin/env python3
"""Waybar battery modules: device-battery.py mouse|keyboard

mouse: Logitech G305, coarse level from the kernel's hid-logitech-hidpp driver.
keyboard: Aula on the Compx 2.4G receiver (3554:fa09), queried over hidraw.
Only the battery read command (0x4A) is ever sent to the keyboard.
"""

import json
import os
import select
import sys
import time
from pathlib import Path

POWER_SUPPLY = Path("/sys/class/power_supply")
HIDRAW = Path("/sys/class/hidraw")
CACHE = Path.home() / ".cache" / "waybar-kbd-battery"

MOUSE_ICON = "\U000f037d"
KEYBOARD_ICON = "\U000f097b"
CHARGING_ICON = "\U000f0084"

# kernel capacity_level -> (battery glyph, CSS class)
LEVELS = {
    "Full": ("\uf240", ""),
    "High": ("\uf241", ""),
    "Normal": ("\uf242", ""),
    "Low": ("\uf243", "low"),
    "Critical": ("\uf244", "critical"),
}

KEYBOARD_ID = "0003:00003554:0000FA09"
REPORT_ID = 0x13
CMD_BATTERY = 0x4A
FRAME_LEN = 20


def emit(text="", tooltip="", css=""):
    print(json.dumps({"text": text, "tooltip": tooltip, "class": css}))


def accent(icons, css):
    """Red icons when healthy; warning and stale states keep their CSS colour."""
    return icons if css else f"<span color='#ff3864' size='115%'>{icons}</span>"


def read(path):
    try:
        return path.read_text().strip()
    except OSError:
        return ""


def mouse():
    for supply in sorted(POWER_SUPPLY.glob("hidpp_battery_*")):
        model = read(supply / "model_name")
        if "G305" not in model:
            continue
        level = read(supply / "capacity_level")
        if read(supply / "online") == "0":
            emit(f"{MOUSE_ICON} Asleep", f"{model}\nMove the mouse to read it", "stale")
        elif level in LEVELS:
            glyph, css = LEVELS[level]
            hint = "\nSwap the AA battery soon" if css else ""
            emit(f"{accent(f'{MOUSE_ICON} {glyph}', css)} {level}", f"{model}\nBattery: {level}{hint}", css)
        else:
            emit(f"{MOUSE_ICON} --", f"{model}\nNo battery level reported", "stale")
        return
    emit()


def keyboard_node():
    """Find the receiver's vendor interface; hidraw numbers change across boots."""
    for node in sorted(HIDRAW.glob("hidraw*")):
        if KEYBOARD_ID not in read(node / "device" / "uevent"):
            continue
        try:
            descriptor = (node / "device" / "report_descriptor").read_bytes()
        except OSError:
            continue
        if b"\x06\x02\xff" in descriptor and b"\x85\x13" in descriptor:
            return Path("/dev") / node.name
    return None


def request(seq, sum_from):
    frame = bytearray(FRAME_LEN)
    frame[0], frame[1], frame[2] = REPORT_ID, CMD_BATTERY, seq
    frame[-1] = sum(frame[sum_from:-1]) & 0xFF
    return bytes(frame)


def decode(frame):
    """Return (percent, charging) for a battery reply, else None."""
    if len(frame) < 7 or frame[0] != REPORT_ID or frame[1] & 0x7F != CMD_BATTERY:
        return None
    if not any(frame[4:-1]):  # receiver echoing our own request
        return None
    percent, charging = frame[5], frame[6] & 0xF0 == 0x10
    if not (charging or 1 <= percent <= 100):
        return None
    return percent, charging


def query(dev):
    fd = os.open(dev, os.O_RDWR | os.O_NONBLOCK)
    try:
        while select.select([fd], [], [], 0.05)[0]:  # drop stale input
            os.read(fd, 64)
        # Community drivers disagree on whether the checksum covers the
        # report ID, so alternate between both forms until one is answered.
        for attempt in range(4):
            os.write(fd, request(attempt // 2, attempt % 2))
            deadline = time.monotonic() + 1.0
            while (left := deadline - time.monotonic()) > 0:
                if not select.select([fd], [], [], left)[0]:
                    break
                reply = decode(os.read(fd, 64))
                if reply:
                    return reply
    finally:
        os.close(fd)
    return None


def show_percent(percent, css, note):
    if percent <= 15:
        level, css = "Critical", "critical"
    elif percent <= 30:
        level, css = "Low", css or "low"
    elif percent <= 60:
        level = "Normal"
    elif percent <= 90:
        level = "High"
    else:
        level = "Full"
    emit(f"{accent(f'{KEYBOARD_ICON} {LEVELS[level][0]}', css)} {percent}%", f"Aula keyboard\nBattery: {percent}%{note}", css)


def keyboard():
    dev = keyboard_node()
    if dev is None:
        emit()
        return
    try:
        reply = query(dev)
    except PermissionError:
        emit(f"{KEYBOARD_ICON} --", f"No access to {dev}\nCheck the udev rule", "stale")
        return
    except OSError as error:
        reply = None
        print(f"{dev}: {error}", file=sys.stderr)

    if reply:
        percent, charging = reply
        if charging:
            emit(f"{KEYBOARD_ICON} {CHARGING_ICON} Charging", "Aula keyboard\nCharging over cable")
            return
        CACHE.parent.mkdir(exist_ok=True)
        CACHE.write_text(f"{percent}\n")
        show_percent(percent, "", "")
        return

    cached = read(CACHE)
    if cached.isdigit():
        seen = time.strftime("%a %I:%M %p", time.localtime(CACHE.stat().st_mtime))
        show_percent(int(cached), "stale", f"\nKeyboard not answering, last read {seen}")
    else:
        emit(f"{KEYBOARD_ICON} --", "Aula keyboard\nNo reply yet. Press a key to wake it", "stale")


if __name__ == "__main__":
    {"mouse": mouse, "keyboard": keyboard}[sys.argv[1]]()
