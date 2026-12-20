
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
    x11-xserver-utils \
    fonts-dejavu-core \
    procps \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

EXPOSE 10000

CMD ["sh", "-c", "rm -f /tmp/.X0-lock /tmp/.X11-unix/X0; Xvfb :0 -screen 0 640x480x16 -ac -noreset & sleep 3; xset -dpms; xset s off; xsetroot -solid '#202020'; dbus-launch --exit-with-session startlxde & sleep 5; x11vnc -display :0 -localhost -forever -nopw -shared -noxdamage -wait 20 -defer 20 -threads -rfbport 5900 & sleep 2; exec websockify --web=/usr/share/novnc/ --heartbeat=30 ${PORT:-10000} 127.0.0.1:5900"]
