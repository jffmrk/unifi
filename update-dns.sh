#!/bin/bash

TODAY=$(date +%Y%m)
LOGPATH="/volume1/inadyn/logs"
LOG="${LOGPATH}/${TODAY}.log"
date >> ${LOG}
inadyn -n -C -f /run/ddns-eth4-inadyn.conf -1 --force >> ${LOG} 2>&1
find ${LOGPATH} -name '*.log' -type f -mtime +90 -exec rm {} +

