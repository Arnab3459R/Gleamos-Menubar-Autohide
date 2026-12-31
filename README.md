<div align="center">

<img src="banner.svg" alt="GleamOS Menu Bar Auto-hide" width="100%">

![Platform](https://img.shields.io/badge/platform-GleamOS-22c55e?style=for-the-badge)
![Desktop](https://img.shields.io/badge/desktop-Cutefish-0ea5e9?style=for-the-badge)
![Shell](https://img.shields.io/badge/shell-bash-1f2937?style=for-the-badge&logo=gnubash)

[Demo](#-demo) · [Install](#-install) · [Uninstall](#%EF%B8%8F-uninstall) · [Credits](#-credits)

</div>

An installer script that makes the top menu bar on GleamOS (Cutefish desktop) auto-hide when a window is maximized.

## ✨ Features

<img src="features.svg" alt="Smart hiding, one-script install, easy undo" width="100%">

## 🎬 Demo

<img src="demo.gif" alt="Auto-hide demo" width="100%">

## ⚙️ How it works

The script reads your installed `cutefish-compositor` version, builds the matching source with the auto-hide patch, and swaps in the new binary using `dpkg-divert`, keeping the original.

## 🚀 Install

Read the script first: it uses `sudo`, installs build packages and replaces the desktop compositor. Use it at your own risk.

```bash
bash gleam-menubar-autohide.sh
```

Then log out and log back in. Messages printed by the script are in Bengali.

## ↩️ Uninstall

```bash
bash gleam-menubar-autohide.sh undo
sudo reboot
```

This restores the original compositor. It does not remove the installed build packages or the `~/menubar-autohide` folder, and does not explicitly turn off the auto-hide setting.

## 📝 Notes

After a `cutefish-compositor` update, your custom build stays in use. Run the script again to rebuild for the new version.

## 🙏 Credits

- Auto-hide patch: [mabelslast/cutefish-tweaks](https://github.com/mabelslast/cutefish-tweaks)
- Compositor: [cutefishos/cutefish-compositor](https://github.com/cutefishos/cutefish-compositor)
- Installer script: made with AI assistance (Claude), published by Arnab
