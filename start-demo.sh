#!/bin/bash
pkill Xvfb; pkill x11vnc; pkill websockify; pkill fluxbox
sleep 1
Xvfb :1 -screen 0 1280x800x24 &
sleep 2
export DISPLAY=:1
fluxbox &
x11vnc -display :1 -forever -nopw -shared -rfbport 5900 &
websockify --web /usr/share/novnc 6080 localhost:5900 &
sleep 2
mvn javafx:run
