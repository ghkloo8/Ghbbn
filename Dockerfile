FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Installer tmate et les outils de virtualisation
RUN apt-get update && apt-get install -y --no-install-recommends \
    tmate \
    qemu-system-x86 \
    qemu-kvm \
    libvirt-daemon-system \
    libvirt-clients \
    bridge-utils \
    virt-manager \
    vim \
    wget \
    curl \
    sudo \
    git \
    python3 \
    python3-pip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Créer un utilisateur non-root pour tmate (optionnel mais recommandé)
RUN useradd -ms /bin/bash tmateuser && echo "tmateuser ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER tmateuser
WORKDIR /home/tmateuser

# Script d’entrée pour lancer tmate automatiquement
CMD ["tmate", "-F"]
