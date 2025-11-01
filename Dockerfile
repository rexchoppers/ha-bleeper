ARG BUILD_FROM=ghcr.io/home-assistant/amd64-base:latest
FROM $BUILD_FROM

WORKDIR /app

# Install Git
RUN apk add --no-cache git bash build-base

# Install rpitx
RUN git clone https://github.com/F5OEO/rpitx

WORKDIR /app/rpitx

RUN sh install.sh

# Install any dependencies
RUN apk add --no-cache python3 py3-pip