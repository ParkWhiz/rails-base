FROM ruby:4.0.1-trixie
LABEL org.opencontainers.image.authors="ParkWhiz <dev@parkwhiz.com>"

WORKDIR /

# ------------------------------
# -- Installing common packages.
# ------------------------------

RUN \
  apt-get update && \
  apt-get install -y --no-install-recommends autoconf bison curl git ruby-dev build-essential file imagemagick nginx nodejs default-mysql-server libreadline6-dev libpq-dev pkg-config bzip2 ca-certificates libffi-dev libgmp-dev libssl-dev libyaml-dev procps zlib1g-dev apache2 dirmngr gnupg vim libjemalloc2 gnupg2 lsb-release libgit2-dev npm && \
  rm -rf /var/lib/apt/lists/*

RUN curl --retry 3 --retry-all-errors -fsSLO https://data.iana.org/time-zones/tzdata-latest.tar.gz && \
    mkdir -p /tmp/tzdata && \
    tar -xzf tzdata-latest.tar.gz -C /tmp/tzdata && \
    echo "Building with IANA tzdata version: $(cat /tmp/tzdata/version)" && \
    zic -b fat -d /usr/share/zoneinfo \
      /tmp/tzdata/africa \
      /tmp/tzdata/antarctica \
      /tmp/tzdata/asia \
      /tmp/tzdata/australasia \
      /tmp/tzdata/etcetera \
      /tmp/tzdata/europe \
      /tmp/tzdata/northamerica \
      /tmp/tzdata/southamerica \
      /tmp/tzdata/backward && \
    rm -rf /tmp/tzdata tzdata-latest.tar.gz
