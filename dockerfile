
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

CMD ["sh", "-c", "rm -f /tmp/.X0-lock /tmp/.X11-unix/X0; Xvfb :0 -screen 0 1280x720x24 -ac & sleep 3; dbus-launch --exit-with-session startlxde & sleep 5; x11vnc -display :0 -forever -nopw -shared -rfbport 5900 & exec websockify --web=/usr/share/novnc/ 0.0.0.0:10000 localhost:5900"]
