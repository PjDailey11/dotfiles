#!/usr/bin/env python3
"""Minimize for Hyprland: minimize.py hide|menu|status [address]

Hidden windows live on special:minimized. Window titles are display data only;
dispatch strings are built from the window address alone.
"""

import json
import re
import subprocess
import sys

WORKSPACE = "special:minimized"
SIGNAL = "-RTMIN+8"  # matches "signal": 8 on the Waybar module
ICONS = {
    "firefox": "\U000f0239",
    "kitty": "\U000f018d",
    "dev.warp.warp": "\U000f018d",
    "com.anthropic.claude": "\U000f06a9",
    "spotify": "\U000f04c7",
}
DEFAULT_ICON = "\U000f08c6"


def hyprctl(*args):
    return subprocess.run(["hyprctl", *args], capture_output=True, text=True, check=True).stdout


def query(what):
    return json.loads(hyprctl("-j", what))


def icon(window):
    return ICONS.get(window["class"].lower(), DEFAULT_ICON)


def hidden():
    return [w for w in query("clients") if w["workspace"]["name"] == WORKSPACE]


def move(address, workspace, follow):
    if not re.fullmatch(r"0x[0-9a-f]+", address):
        raise SystemExit(f"bad window address: {address}")
    lua = (
        f'hl.dsp.window.move({{ workspace = "{workspace}", '
        f'follow = {"true" if follow else "false"}, window = "address:{address}" }})'
    )
    result = hyprctl("dispatch", lua).strip()
    if result != "ok":
        raise SystemExit(result)
    subprocess.run(["pkill", SIGNAL, "-x", "waybar"], check=False)


def hide(address=None):
    address = address or query("activewindow").get("address")
    if address:
        move(address, WORKSPACE, follow=False)


def restore(address):
    move(address, str(query("activeworkspace")["id"]), follow=True)


def menu():
    windows = hidden()
    if len(windows) == 1:
        restore(windows[0]["address"])
    if len(windows) < 2:
        return
    lines = [f"{icon(w)}  {w['class']}: {' '.join(w['title'].split())}" for w in windows]
    choice = subprocess.run(
        ["rofi", "-dmenu", "-i", "-p", "Restore", "-format", "i"],
        input="\n".join(lines), capture_output=True, text=True,
    ).stdout.strip()
    if choice.isdigit():
        restore(windows[int(choice)]["address"])


def status():
    windows = hidden()
    tooltip = "\n".join(f"{w['class']}: {w['title']}" for w in windows)
    text = "  ".join(icon(w) for w in windows)
    # Waybar reads tooltips as markup, so window titles must be escaped.
    tooltip = tooltip.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    print(json.dumps({"text": text, "tooltip": tooltip}))


if __name__ == "__main__":
    {"hide": hide, "menu": menu, "status": status}[sys.argv[1]](*sys.argv[2:3])
