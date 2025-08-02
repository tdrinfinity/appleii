FROM debian:bullseye-slim

# Install build dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    curl \
    unzip \
    python3 \
    python3-pip \
    wget \
    make \
    bsdmainutils \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Build cc65 and make it globally available
WORKDIR /opt
RUN git clone https://github.com/cc65/cc65.git
WORKDIR /opt/cc65
RUN make && make avail
