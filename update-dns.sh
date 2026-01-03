#!/bin/bash
##
## Run daily at 2:10am to force update ddns providers.
##
## crontab entry:
## 10 2 * * * /volume1/inadyn/update-dns.sh
##

## Path to inadyn conf
DDNS_CONF=/run/ddns-eth4-inadyn.conf
BACKUP_DDNS_CONF=ddns-eth4-inadyn.conf

cd "$(dirname $0)"

TODAY=$(date +%Y%m)
LOGPATH="logs"
LOG="${LOGPATH}/${TODAY}.log"
date >> ${LOG}

## Force update
inadyn -n -C -f ${DDNS_CONF} -1 --force >> ${LOG} 2>&1

## Delete old logs
find ${LOGPATH} -name '*.log' -type f -mtime +90 -exec rm {} +

## Check if the config changed
diff ${DDNS_CONF} ${BACKUP_DDNS_CONF}.last > /dev/null 2>&1
if [ $? -ne 0 ]
then
    . ./_telegram.sh
    telegram_notify "DDNS config changed"
    TIMESTAMP=$(date +%Y%m%d%H%M%S)
    cp ${DDNS_CONF} ${BACKUP_DDNS_CONF}.last
    cp ${DDNS_CONF} ${BACKUP_DDNS_CONF}.${TIMESTAMP}
    echo "🔴 DDNS config changed" >> ${LOG}
fi
