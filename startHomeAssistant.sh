sudo docker run -d \
  --name homeassistant \
  --privileged \
  --restart=unless-stopped \
  -e TZ=MY_TIME_ZONE \
  -v /home/alex/homeAssistant:/config \
  -v /run/dbus:/run/dbus:ro \
  --network mqtt \
  -p 8123:8123\
  ghcr.io/home-assistant/home-assistant:stable
