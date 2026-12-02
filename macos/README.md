# macOS

Bits for Macs that `install.sh` does not touch. Set these up by hand.

## Keyboard layout: `MFL-QWERTZ.bundle`

"U.S. (QWERTZ)" is the US layout with Y and Z swapped, made with [Ukelele](https://software.sil.org/ukelele/).

```sh
cp -R macos/MFL-QWERTZ.bundle ~/Library/Keyboard\ Layouts/
```

Log out and back in, then add it under System Settings → Keyboard → Input Sources → Edit → + (it is listed under English).
