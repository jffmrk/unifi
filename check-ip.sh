#!/bin/bash
##
## Check current IP address and notify if it changes.
##
## This is used by one of the ddns providers to check if the IP address has changed.
##
## Modify the ddns config (in /run/ddns-eth4-inadyn.conf for me)
##
## custom updates.dnsomatic.com:2 {
##     hostname = "all.dnsomatic.com"
##     username = "xxx"
##     password = "xxx"
##     ddns-server = "updates.dnsomatic.com"
##     ddns-path = "/nic/update?hostname=%h&myip=%i&wildcard=NOCHG&mx=NOCHG&backmx=NOCHG"
##     checkip-command = "/volume1/inadyn/check-ip.sh"
## }
##

cd "$(dirname $0)"

TODAY=$(date +%Y%m)
LOGPATH="/volume1/inadyn/logs"
LOG="${LOGPATH}/${TODAY}-check.log"
IPFILE="${LOGPATH}/ip.txt"
CUR_IP=$(curl -s ipecho.net/plain 2> /dev/null)
LAST_IP=$(cat ${IPFILE})
PREFIX=$(date)
echo "[${PREFIX}] ${CUR_IP}" >> ${LOG}

# Notify on change
if [[ "${CUR_IP}" != "${LAST_IP}" ]]
then
    . ./_telegram.sh
    telegram_notify "NEW IP Address: ${CUR_IP} (was ${LAST_IP})"
    echo "${CUR_IP}" > ${IPFILE}
fi

echo ${CUR_IP}
