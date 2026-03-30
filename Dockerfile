FROM perl:5.38-slim

# Install system dependencies needed by LWP::UserAgent and build tools
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install CPAN modules
RUN cpanm --notest \
        LWP::UserAgent \
        JSON::PP \
        Net::MQTT::Simple

WORKDIR /app

COPY homewizard-p1-mqtt.pl /app/homewizard-p1-mqtt.pl
COPY sample/ /app/sample/
COPY docker-entrypoint.sh /app/docker-entrypoint.sh
RUN chmod 755 /app/homewizard-p1-mqtt.pl /app/docker-entrypoint.sh

# Config file is mounted via a volume at /config/ at runtime.
# The entrypoint script copies the sample file there if it is not present yet.

ENTRYPOINT ["/app/docker-entrypoint.sh"]
CMD ["-config=/config/config.txt"]
