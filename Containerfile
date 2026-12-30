FROM i.anatase.org/base:stable

# 1. Enable Terra (Fyra Labs) for Noctalia ecosystem packages (umbriel, luciole, etc.)
RUN dnf -y install --nogpgcheck \
      --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' \
      terra-release

# 2. Install Noctalia stack + desktop glue (matching Anatase's Niri example conventions)
RUN dnf -y --setopt=install_weak_deps=False install \
    umbriel \
    noctalia \
    luciole \
    greetd \
    dbus \
    ghostty \
    bibata-cursor-theme \
    brightnessctl \
    playerctl \
    oo7-daemon \
    oo7-portal \
    pam_oo7 \
    gvfs \
    gvfs-afc \
    gvfs-fuse \
    gvfs-gphoto2 \
    gvfs-mtp \
    gvfs-smb \
    network-manager-applet \
    nm-connection-editor \
    nm-connection-editor-desktop \
    NetworkManager-libreswan-gnome \
    NetworkManager-openconnect-gnome \
    NetworkManager-openvpn-gnome \
    NetworkManager-ppp \
    NetworkManager-ssh-gnome \
    xdg-desktop-portal \
    xdg-desktop-portal-gtk \
    xdg-user-dirs-gtk \
    && dnf clean all

# 3. Install noctalia-greeter from Copr (matches examples/niri/Containerfile)
RUN dnf -y copr enable lionheartp/Hyprland && \
    dnf -y install noctalia-greeter-git && \
    dnf clean all

# 4. Copy greetd configuration to launch noctalia-greeter into umbriel
COPY files/etc/greetd/config.toml /etc/greetd/config.toml

# 5. Copy default umbriel and noctalia configs for new users
COPY files/config/ /etc/skel/.config/

# 6. Enable greetd as the graphical display manager
RUN systemctl enable greetd.service && \
    systemctl set-default graphical.target

# Cleanup (leave this here)
RUN rm -rf /var && \
    mkdir -p /var/tmp
