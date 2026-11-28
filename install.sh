#!/bin/sh
# Adds Public Footprint Search to the applications menu (Kali and other Linux desktops).
# Run it from inside this folder:   sh install.sh
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
APPDIR="$HOME/.local/share/footprint"
MENU="$HOME/.local/share/applications"
mkdir -p "$APPDIR" "$MENU"
cp "$HERE/footprint.py" "$APPDIR/footprint.py"

cat > "$MENU/footprint.desktop" <<END
[Desktop Entry]
Type=Application
Name=Public Footprint Search
Comment=Look up a name, username or email on public sites
Exec=python3 $APPDIR/footprint.py --gui
Icon=system-search
Terminal=false
Categories=Network;Utility;
END

cat > "$MENU/footprint-terminal.desktop" <<END
[Desktop Entry]
Type=Application
Name=Public Footprint Search (Terminal)
Comment=Terminal version of Public Footprint Search
Exec=python3 $APPDIR/footprint.py
Icon=utilities-terminal
Terminal=true
Categories=Network;Utility;
END

echo "Installed. Look for 'Public Footprint Search' in your applications menu."
python3 -c "import tkinter" 2>/dev/null || echo "The window version needs Tkinter:  sudo apt install python3-tk"
command -v xclip >/dev/null 2>&1 || command -v wl-copy >/dev/null 2>&1 || echo "For automatic copying in the terminal version:  sudo apt install xclip"
