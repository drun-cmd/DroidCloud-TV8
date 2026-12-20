
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:0

RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-terminal \
    xfce4-goodies \
    novnc \
    websockify \
    x11vnc \
    xvfb \
    x11-utils \
    dbus-x11 \
    procps \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

EXPOSE 10000

CMD ["sh", "-c", "set -e; Xvfb :0 -screen 0 1280x800x24 -ac & sleep 3; xdpyinfo -display :0 >/dev/null; dbus-launch --exit-with-session startxfce4 & sleep 8; x11vnc -display :0 -forever -nopw -shared -rfbport 5900 & sleep 2; exec websockify --web=/usr/share/novnc/ 0.0.0.0:10000 localhost:5900"]
