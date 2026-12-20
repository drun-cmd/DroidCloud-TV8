
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:0

RUN apt-get update && apt-get install -y \
    lxde-core \
    lxterminal \
    pcmanfm \
    novnc \
    websockify \
    x11vnc \
    xvfb \
    xauth \
    dbus-x11 \
    procps \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

EXPOSE 10000

CMD ["sh", "-c", "rm -f /tmp/.X0-lock /tmp/.X11-unix/X0; Xvfb :0 -screen 0 800x600x16 -ac & sleep 3; dbus-launch --exit-with-session startlxde & sleep 5; x11vnc -display :0 -forever -nopw -shared -noxdamage -quality 5 -rfbport 5900 & exec websockify --web=/usr/share/novnc/ ${PORT:-10000} localhost:5900"]
