#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
#dnf5 install -y tmux

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

#systemctl enable podman.socket

# Install niri and DankMaterialShell
dnf5 -y copr enable avengemedia/dms
dnf5 -y install niri dms qt6ct-kde adw-gtk3-theme xdg-desktop-portal-gnome
dnf5 -y copr disable avengemedia/dms

# Copy in the edited niri-portals.conf
cp /ctx/niri-portals.conf /usr/share/xdg-desktop-portal/niri-portals.conf

# Create a /nix directory for the determinate systems installer to bind to
mkdir /nix

# Create a custom gamemode that renders at 1440x960
# mkdir -p -m 755 /etc/environment.d
# printf 'if [ "$CLIENT" = "steam-halfres" ]; then\n  export INTERNAL_WIDTH=1440\n  export INTERNAL_HEIGHT=960\nfi' >/etc/environment.d/gamescope-session-plus-steam-halfres.conf
# ln -s /usr/share/gamescope-session-plus/sessions.d/steam /usr/share/gamescope-session-plus/sessions.d/steam-halfres
# sed \
#   -e 's/gamescope-session-plus steam/gamescope-session-plus steam-halfres/' \
#   -e 's/Steam Gaming Mode/Steam Gaming Mode \(1440x960\)/' \
#   /usr/share/wayland-sessions/gamescope-session.desktop >/usr/share/wayland-sessions/gamescope-session-halfres.desktop
