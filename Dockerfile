FROM gotenberg/gotenberg:9.12.0-libreoffice

USER root

COPY --chmod=644 local.conf /etc/fonts/local.conf

# hadolint ignore=DL3008
RUN echo "deb http://deb.debian.org/debian trixie contrib" \
      > /etc/apt/sources.list.d/contrib.list \
    && echo "ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true" \
      | debconf-set-selections \
    && apt-get update -qq \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
        wget \
        fonts-inter=4.1+ds-1 \
        fonts-texgyre=20180621-6 \
        fonts-liberation=1:2.1.5-3 \
        fonts-crosextra-caladea=20200211-2 \
        fonts-crosextra-carlito=20230309-2 \
        ttf-mscorefonts-installer=3.8.1 \
    && fc-cache -fv \
    && apt-get purge -y --auto-remove wget \
    && rm -rf /var/lib/apt/lists/* /etc/apt/sources.list.d/contrib.list

USER gotenberg
