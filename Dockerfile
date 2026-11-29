
FROM ubuntu:24.04

# =================================
# USER CONFIGURATION
# =================================
ARG TERMINAL_USER=ubuntu
ARG TERMINAL_PASSWORD=ChangeMe123!

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV TERM=xterm-256color

# Update and install packages
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
    bash bash-completion \
    coreutils curl wget git \
    nano vim neovim htop btop \
    procps iputils-ping iproute2 net-tools \
    dnsutils traceroute openssh-client \
    ca-certificates gnupg lsb-release \
    software-properties-common \
    build-essential gcc g++ make cmake pkg-config \
    python3 python3-pip python3-venv python3-dev pipx \
    nodejs npm \
    zip unzip p7zip-full tar gzip xz-utils \
    jq less file tree rsync tmux screen \
    sudo tzdata locales tini \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create terminal user and password
RUN useradd -m -s /bin/bash "$TERMINAL_USER" && \
    echo "$TERMINAL_USER:$TERMINAL_PASSWORD" | chpasswd && \
    echo "$TERMINAL_USER ALL=(ALL) ALL" > "/etc/sudoers.d/$TERMINAL_USER" && \
    chmod 0440 "/etc/sudoers.d/$TERMINAL_USER"

WORKDIR /home/${TERMINAL_USER}

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/start.sh"]
