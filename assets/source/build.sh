#!/bin/bash
# Renders profile.html into ../*.webp. Needs a headless Chromium ($CHROME) and Python with Pillow.
cd "$(dirname "$0")" || exit 1
shot() { # name width height
  "$CHROME" --headless --screenshot="$1.png" --window-size="$2,$3" --force-device-scale-factor=2 --hide-scrollbars \
    --default-background-color=00000000 --allow-file-access-from-files --user-data-dir="$(mktemp -d)" "file://$PWD/profile.html#$1" 2>/dev/null
  python3 -c "from PIL import Image; import sys; Image.open(sys.argv[1]+'.png').save('../'+sys.argv[1]+'.webp', quality=92, method=6)" "$1" && rm "$1.png"
}
shot hero-light 850 440 & shot hero-dark 850 440 & shot aero 850 340 & shot atlas 425 300 &
shot atelier 425 300 & shot volcanic 425 300 & shot codeedit 425 300 &
shot tools-light 850 152 & shot tools-dark 850 152 & wait
