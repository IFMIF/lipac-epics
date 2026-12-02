# -----------------------------------------------------------------------------
# Debian 13 (Trixie) plus all the packages required to compile EPICS
# -----------------------------------------------------------------------------

FROM debian:trixie AS base

ARG DEBIAN_FRONTEND="noninteractive"

RUN apt update && apt upgrade -y && apt install -y \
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

# -----------------------------------------------------------------------------
# EPICS 7.0 distribution for LIPAc
# Compile everything to a temporary workspace.
# -----------------------------------------------------------------------------

FROM base AS build

# Prepare the working environment.
COPY . /work
WORKDIR /work

# Git submodules are a bit tricky and sometimes become desynchronized.
# To prevent issues, we forcefully clone/update the submodules.
RUN ./update_submodules.sh

# Ugly hack to fix compilation problems with areaDetector
RUN ln -s /usr/include/libxml2/libxml /usr/include/

# Compile EPICS.
RUN mkdir -p /opt/epics-7.0
RUN make EPICS_TARGET=/opt/epics-7.0 -j8

# -----------------------------------------------------------------------------
# Final step, create the clean image.
# -----------------------------------------------------------------------------

FROM base
COPY --from=build /opt/ /opt/
