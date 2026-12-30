FROM i.anatase.org/base:stable

# 1. Enable Terra (Fyra Labs) for Noctalia ecosystem packages
RUN dnf5 -y install --nogpgcheck \
      --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' \
      terra-release

RUN dnf5 -y install \
      greetd \
      dbus \
      umbriel \
      noctalia \
      noctalia-greeter \
      luciole \
      xdg-desktop-portal \
    && dnf5 clean all

COPY files/etc/greetd/config.toml /etc/greetd/config.toml

RUN systemctl enable greetd.service

# Cleanup (leave this here)
RUN rm -rf /var && \
    mkdir -p /var/tmp
