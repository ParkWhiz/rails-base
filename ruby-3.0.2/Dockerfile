FROM ruby:3.0.2-bullseye
MAINTAINER ParkWhiz <dev@parkwhiz.com>

WORKDIR /

# ------------------------------
# -- Installing common packages.
# ------------------------------

RUN \
  apt-get update && \
  apt-get install -y --no-install-recommends autoconf bison curl git ruby-dev build-essential libpcre3-dev file imagemagick nginx nodejs default-mysql-server libreadline6-dev libpq-dev pkg-config bzip2 ca-certificates libffi-dev libgmp-dev libssl-dev libyaml-dev procps zlib1g-dev apache2 dirmngr gnupg vim libjemalloc2 gnupg2 lsb-release && \
  rm -rf /var/lib/apt/lists/*

# We need a newer version of postgress
RUN curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc| gpg --dearmor -o /etc/apt/trusted.gpg.d/postgresql.gpg && \
  echo $(lsb_release -cs) && \
  sh -c 'echo "deb https://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list' && \
  apt update && \
  apt install -y --no-install-recommends postgresql-client-17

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
