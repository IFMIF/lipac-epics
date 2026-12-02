#!/bin/bash

# Abort the whole script if any step fails
set -eo pipefail

# Ensure that we are root
if [ "$EUID" -ne 0 ]; then
        echo "Please run as root"
        exit
fi

# First, update the package cache
apt update

# Libraries and tools required to compile EPICS
apt -y install \
	gcc \
	g++ \
	git \
	make \
	pkg-config \
	perl-modules-5.40 \
	re2c \
	rpcsvc-proto \
	doxygen \
	xz-utils \
	libevent-dev \
	libexpat1-dev \
	libopen62541-1.4-dev \
	libopen62541-1.4-tools \
	libpcre2-dev \
	libreadline-dev \
	libssl-dev \
	libtirpc-dev \
	libusb-1.0-0 \
	libusb-1.0-0-dev \
	libxml2-dev \
	zlib1g-dev
