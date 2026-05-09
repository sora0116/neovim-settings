FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ARG USER_UID=1000
ARG USER_GID=1000

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        git \
        neovim \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /home/nvim/.config/nvim /home/nvim/.local/share/nvim /home/nvim/.local/state/nvim /home/nvim/.cache/nvim \
    && chown -R ${USER_UID}:${USER_GID} /home/nvim

WORKDIR /workspace
