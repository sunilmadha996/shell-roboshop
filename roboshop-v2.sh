#!/bin/bash

AMI_ID="ami-0055977a6e828a4f4"
ZONE_ID="Z07256683RLTPGQXAKPB5" # replace with your zone ID
DOMAIN_NAME="sunil-devops.online" # replace with your domain name
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

### Validation ###
if [ $# -lt 2 ]; then
    echo -e "$R ERROR:: Atleast 2 arguments required $N"
    echo "USAGE: $0 [create/delete] [instance1] [instance2...]"
    exit 1
fi

ACTION=$1
shift   #first argument should be removed

if [ "$ACTION" != "create" ] && [ "$ACTION" != "delete" ]; then
    echo -e "$R ERROR first argument should be either create or delete$N"
    echo "USAGE: $0 [create/delete] [instance1] [instance2...]"
    exit 1
fi