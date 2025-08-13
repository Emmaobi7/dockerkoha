# Dockerfile
FROM ubuntu:22.04

# Avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Update and install dependencies
RUN apt update && apt install -y \
    apt-transport-https \
    ca-certificates \
    curl \
    sudo \
    gnupg \
    lsb-release \
    apache2 \
    mariadb-server

# Create keyring folder
RUN mkdir -p --mode=0755 /etc/apt/keyrings

# Add Koha GPG key
RUN curl -fsSL https://debian.koha-community.org/koha/gpg.asc -o /etc/apt/keyrings/koha.asc

# Add Koha repository
RUN bash -c 'cat <<EOF > /etc/apt/sources.list.d/koha.sources
Types: deb
URIs: https://debian.koha-community.org/koha/
Suites: 25.05
Components: main
Signed-By: /etc/apt/keyrings/koha.asc
EOF'

# Install Koha
RUN apt update && apt install -y koha-common

# Enable required Apache modules
RUN a2enmod rewrite cgi headers proxy_http

# Expose the Koha ports
EXPOSE 80 8080 8081

# Start Apache in foreground
CMD ["apachectl", "-D", "FOREGROUND"]

