FROM parkwhiz/rails-base:ruby-3.0.2_20250813112626
MAINTAINER ParkWhiz <dev@parkwhiz.com>

WORKDIR /


# ---------------------
# -- Installing Docker.
# ---------------------

# https://docs.docker.com/engine/install/debian/
RUN \
  curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg && \
  echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/debian $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null && \
  apt-get update && \
  apt-get install -y --no-install-recommends docker-ce docker-ce-cli containerd.io chromium && \
  rm -rf /var/lib/apt/lists/*

RUN \
  export PHANTOM_JS="phantomjs-2.1.1-linux-x86_64" && \
  wget https://bitbucket.org/ariya/phantomjs/downloads/$PHANTOM_JS.tar.bz2 &&\
  tar xvjf $PHANTOM_JS.tar.bz2 && \
  mv $PHANTOM_JS /usr/local/share && \
  ln -sf /usr/local/share/$PHANTOM_JS/bin/phantomjs /usr/local/bin && \
  chmod +x /usr/local/bin/phantomjs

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
