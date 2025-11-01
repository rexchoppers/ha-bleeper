ARG BUILD_FROM
FROM $BUILD_FROM

WORKDIR /app

# Install Git
RUN apk add --no-cache \
    git \
    bash \
    build-base \
    cmake \
    make \
    gcc \
    g++


# Install rpitx
RUN git clone https://github.com/F5OEO/rpitx

WORKDIR /app/rpitx

RUN git clone https://github.com/F5OEO/librpitx


# Install any dependencies
RUN apk add --no-cache python3 py3-pip