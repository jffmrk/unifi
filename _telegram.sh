#!/bin/bash
##
## Telegram Notification
##

# Telegram Credentials (BOT_TOKEN and CHAT_ID)
. ./_secrets.sh

# Send message to Telegram
function telegram_notify() {
    local MESSAGE="${1}"
    local TODAY=$(date +%Y%m)
    local LOGPATH="logs"
    local LOG="${LOGPATH}/${TODAY}-telegram.log"
    date >> ${LOG}

    curl -s -X POST "https://api.telegram.org/bot${BOT_TOKEN}/sendMessage" \
        -d "chat_id=${CHAT_ID}" \
        -d "text=${MESSAGE}" >> ${LOG} 2>&1
}
