<div align="center">

# Rusty Teams

> Fork of [dariogriffo/rusty-teams-debian](https://github.com/dariogriffo/rusty-teams-debian) (MIT); the original packaging is by Dario Griffo. Served at [deb.gaofn.xyz](https://deb.gaofn.xyz) for Debian 12 (bookworm) and 13 (trixie).

**A fast, native Microsoft Teams chat client.**

![GitHub Release](https://img.shields.io/github/v/release/danieldaeschle/rusty-teams?display_name=tag&color=%23a6a)
![GitHub License](https://img.shields.io/github/license/danieldaeschle/rusty-teams)

</div>

## About

Rusty Teams is a native Microsoft Teams client written in Rust with GPUI.
It covers chats, channels, meetings and calls with video and screen sharing,
desktop notifications and a tray icon, and runs on X11 and Wayland.

Rusty Teams is an unofficial client and is not affiliated with Microsoft.

**The command is `teams`.** Launch it from your desktop's application menu
or run `teams` from a terminal.

It signs in through a Teams web page in your own Chromium- or Firefox-based
browser (Chrome, Chromium, Edge, Brave, Vivaldi, Firefox, Zen, LibreWolf...)
and never sees your password.

Updates come through apt: installed under /usr, Rusty Teams never replaces
itself. To silence its notice about newer GitHub releases, set
`RUSTY_TEAMS_DISABLE_UPDATES=1` in your environment.

**[Read the documentation](https://github.com/danieldaeschle/rusty-teams#readme)**
