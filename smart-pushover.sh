#!/bin/bash

# Pushover API details
APP_TOKEN="af6e52azy4kszpefx84wjfaa5wyz5x"
USER_TOKEN="ubpe4yrvf6fhxo2kq9rofsz51nkb8y"
MESSAGE="$SMARTD_MESSAGE"
TITLE="$(hostname) SMARTD"

echo "$(date) $TITLE - $MESSAGE" >> /root/smart-pushover.log

# Send the notification using curl
curl -s \
  --form-string "token=$APP_TOKEN" \
  --form-string "user=$USER_TOKEN" \
  --form-string "message=$MESSAGE" \
  --form-string "title=$TITLE" \
  https://api.pushover.net/1/messages.json

