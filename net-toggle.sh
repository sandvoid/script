#!/usr/bin/env bash

STATUS=$(nmcli networking connectivity)

if [ "$STATUS" = "none" ] || [ "$STATUS" = "portal" ] || [ "$STATUS" = "limited" ]; then
    echo "Turning Internet ON..."
    nmcli networking on
else
    echo "Turning Internet OFF..."
    nmcli networking off
fi
