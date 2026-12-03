FROM ubuntu:24.04

RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl nodejs sudo unzip git \
  && rm -rf /var/lib/apt/lists/*

# Fetch the installer from its canonical source and fail if the download fails.
RUN curl -fsSL --retry 3 --max-time 60 \
    https://raw.githubusercontent.com/flisk-sh/flisk-sh.github.io/11dd63059ef7be861320d45a2f50aafeade66c9c/install.sh \
    -o /tmp/install-flisk.sh \
  && sh /tmp/install-flisk.sh \
  && rm /tmp/install-flisk.sh \
  && flisk --version

# Flisk 1.4+ needs Bun 1.2+ on PATH for `flisk project`.
RUN curl -fsSL https://bun.sh/install | BUN_INSTALL=/usr/local bash

WORKDIR /workspace

CMD ["flisk", "--help"]
