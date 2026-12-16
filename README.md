![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/rusty-teams-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/rusty-teams-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/rusty-teams-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/rusty-teams-debian)

<h1>
   <p align="center">
     <a href="https://github.com/danieldaeschle/rusty-teams"><img src="https://github.com/dariogriffo/rusty-teams-debian/blob/main/rusty-teams-logo.png" alt="Rusty Teams Logo" width="128" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/rusty-teams-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>Rusty Teams for Debian
   </p>
</h1>
<p align="center">
 A fast, native Microsoft Teams chat client written in Rust.
</p>

# Rusty Teams for Debian

This repository contains build scripts to produce the _unofficial_ Debian and
Ubuntu packages (.deb) for [Rusty Teams](https://github.com/danieldaeschle/rusty-teams/) hosted at
[deb.griffo.io](https://deb.griffo.io)

The package is called `rusty-teams`; **the command is `teams`**. It is a
desktop (GPUI) application: launch it from the application menu, or run
`teams`. Rusty Teams is an unofficial Microsoft Teams client, not affiliated
with Microsoft. It covers chats, channels, meetings and calls with video and
screen sharing, desktop notifications and a tray icon, on X11 and Wayland.

Currently supported distros are:
- Debian Bookworm (v12), Trixie (v13), Forky (v14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04)

Supported architectures:
- amd64 (x86_64) - All distributions above

Upstream only publishes a Linux build for x86_64, so there are no arm64,
i386, armhf, armel or riscv64 packages.

One package is built and shared by every suite
(`rusty-teams_<version>-<build>~griffo_amd64.deb`). It repackages upstream's
own Linux build: the `teams` binary, the desktop entry, the icons and the
AppStream metainfo. The dependencies are declared so they resolve on every
supported suite (including the t64 library renames). The libraries used only
for calls (PipeWire for Wayland screen sharing, VA-API/GBM/DRM for hardware
video, the X11 capture extensions), the Vulkan drivers and `libmpv2` for chat
video clips are recommended.

Signing in happens in your own browser: Rusty Teams opens a Teams web page in
your default browser if it is Chromium- or Firefox-based (Chrome, Chromium,
Edge, Brave, Vivaldi, Firefox, Zen, LibreWolf...), and never sees the
password. A browser is therefore suggested.

The package conflicts with Microsoft's discontinued `teams` Linux package,
which also installed `/usr/bin/teams`.

Updates come through apt. Installed under `/usr`, Rusty Teams never replaces
itself and doesn't offer its own install to `~/.local`. It may still tell you
that a newer release exists on GitHub before the mirror carries it; set
`RUSTY_TEAMS_DISABLE_UPDATES=1` in your environment to turn that check off.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the Rusty Teams source code, see
[Rusty Teams](https://github.com/danieldaeschle/rusty-teams/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-rusty-teams-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-rusty-teams-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/rusty-teams-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y rusty-teams
```

### Manual Installation

1. Download the .deb package from
   the [Releases](https://github.com/dariogriffo/rusty-teams-debian/releases) page.
2. Install it with apt, so the dependencies are pulled in.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

```sh
./build.sh <rusty_teams_version> <build_version> amd64
# Example: ./build.sh 0.10.1 1 amd64   ('all' builds the same single architecture)
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates

## Disclaimer

- This repo is not open for issues related to Rusty Teams. This repo is only for _unofficial_ Debian packaging.
