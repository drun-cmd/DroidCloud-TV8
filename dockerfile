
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
    dbus-x11 \
    procps \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

EXPOSE 10000

CMD ["sh", "-c", "Xvfb :0 -screen 0 1280x800x24 & sleep 2; dbus-launch startxfce4 & sleep 5; x11vnc -display :0 -forever -nopw -shared -bg; websockify --web=/usr/share/novnc/ 0.0.0.0:10000 localhost:5900"]
