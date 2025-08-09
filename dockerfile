FROM dorowu/ubuntu-desktop-lxde-vnc:focal

USER root

# Install Microsoft Edge
RUN apt-get update && \
    apt-get install -y wget gnupg && \
    wget https://packages.microsoft.com/keys/microsoft.asc -O- | gpg --dearmor > microsoft.gpg && \
    install -o root -g root -m 644 microsoft.gpg /usr/share/keyrings/ && \
    sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/repos/edge stable main" > /etc/apt/sources.list.d/microsoft-edge.list' && \
    apt-get update && \
    apt-get install -y microsoft-edge-stable && \
    rm -f microsoft.gpg && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Chromium browser
# RUN apt-get update && \
#     apt-get install -y chromium-browser && \
#     apt-get clean && rm -rf /var/lib/apt/lists/*


# Set default user to avoid permission issues
USER 1000

# Expose the noVNC port
EXPOSE 80