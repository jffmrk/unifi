#!/bin/bash

TODAY=$(date +%Y%m)
LOGPATH="/volume1/inadyn/logs"
LOG="${LOGPATH}/${TODAY}-check.log"
IPFILE="${LOGPATH}/ip.txt"
#CUR_IP=$(curl -s ifconfig.me/ip 2> /dev/null)
CUR_IP=$(curl -s ipecho.net/plain 2> /dev/null)
LAST_IP=$(cat ${IPFILE})
PREFIX=$(date)
echo "[${PREFIX}] ${CUR_IP}" >> ${LOG}

# Telegram SortinoSurferBot
BOT_TOKEN="8404566059:AAEFmbz8drbUBT5cqIPKKCVlIdCsY4lwDDw"
CHAT_ID="-1003678073458"
if [[ "${CUR_IP}" != "${LAST_IP}" ]]
then
    curl -s -X POST "https://api.telegram.org/bot${BOT_TOKEN}/sendMessage" \
        -d "chat_id=${CHAT_ID}" \
        -d "text=NEW IP Address: ${CUR_IP} (was ${LAST_IP})" >> ${LOG} 2>&1
    echo "${CUR_IP}" > ${IPFILE}
fi

echo ${CUR_IP}
