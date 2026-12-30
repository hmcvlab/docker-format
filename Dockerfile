FROM ubuntu:26.04

SHELL ["/bin/bash", "-c", "-o", "pipefail"]

USER root
RUN apt-get update -y && \
  apt-get install -y --no-install-recommends \
  perl \
  black \
  clang-format \
  python3-pytest \
  shfmt \
  wget \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

# Copy custom scripts into /usr/local/bin
RUN ARCH="$(uname -m | sed 's/aarch64/-arm64/;s/x86_64//')" && \
  wget --progress=dot:mega -O /usr/local/bin/latexindent \
  --no-check-certificate \
  "https://github.com/cmhughes/latexindent.pl/releases/download/V4.0.3/latexindent-linux${ARCH}" && \
  chmod +x /usr/local/bin/latexindent

# Copy configs folder into /etc
COPY configs /etc

# Entrypoint
COPY format.sh /usr/local/bin/format
RUN chmod +x /usr/local/bin/format

USER ubuntu
WORKDIR /app
ENTRYPOINT ["format"]
