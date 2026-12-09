# Pull base image.
FROM ubuntu:24.04

COPY . /opt/signalgp-lite

SHELL ["/bin/bash", "-c"]

# Define default working directory.
WORKDIR /opt/signalgp-lite

# Prevent interactive time zone config.
# adapted from https://askubuntu.com/a/1013396
ENV DEBIAN_FRONTEND=noninteractive

RUN \
  echo 'Acquire::http::Timeout "60";' >> "/etc/apt/apt.conf.d/99timeout" \
    && \
  echo 'Acquire::ftp::Timeout "60";' >> "/etc/apt/apt.conf.d/99timeout" \
    && \
  echo 'Acquire::Retries "100";' >> "/etc/apt/apt.conf.d/99timeout" \
    && \
  echo "buffed apt-get resiliency"

RUN \
  apt-get update -qq \
    && \
  apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    clang-18 \
    cmake \
    curl \
    doxygen \
    gdb \
    git \
    gzip \
    libbenchmark-dev \
    libclang-18-dev \
    libdwarf-dev \
    llvm-18-dev \
    locales \
    nodejs \
    npm \
    python3 \
    python3-dev \
    python3-pip \
    python3-venv \
    rename \
    tar \
    xz-utils \
    && \
  apt-get clean \
    && \
  rm -rf /var/lib/apt/lists/* \
    && \
  echo "installed apt packages"

# put clang 18 and its llvm tools on PATH
ENV PATH="/usr/lib/llvm-18/bin:${PATH}"

# install Python packages into a virtual environment on PATH
# (system pip is externally managed on ubuntu 24.04)
ENV VIRTUAL_ENV=/opt/venv
ENV PATH="${VIRTUAL_ENV}/bin:${PATH}"
RUN \
  python3 -m venv "${VIRTUAL_ENV}" \
    && \
  python3 -m pip install --timeout 60 --retries 100 --upgrade pip \
    && \
  python3 -m pip install --timeout 60 --retries 100 -r /opt/signalgp-lite/third-party/requirements.txt \
    && \
  python3 -m pip install --timeout 60 --retries 100 -r /opt/signalgp-lite/docs/requirements.txt \
    && \
  python3 -m pip install --timeout 60 --retries 100 editorconfig-checker==2.3.54 \
    && \
  ln -s "${VIRTUAL_ENV}/bin/ec" "${VIRTUAL_ENV}/bin/editorconfig-checker" \
    && \
  echo "installed Python packages"

RUN \
  npm install -g jsonlint@1.6.3 \
    && \
  echo "installed npm dependencies"

RUN \
  make install-test-dependencies \
    && \
  echo "installed test dependencies"

# set up locale
# adapted from https://stackoverflow.com/a/55077451
RUN \
  locale-gen en_US.UTF-8 \
    && \
  echo "generated en_US.UTF-8 locale"

ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

# set up unprivileged user with access to /opt/signalgp-lite
RUN \
  useradd --create-home --shell /bin/bash user \
    && \
  chgrp --recursive user /opt/signalgp-lite \
    && \
  chmod --recursive g+rwx /opt/signalgp-lite \
    && \
  echo "user granted permissions to /opt/signalgp-lite"

USER user

CMD ["bash"]
