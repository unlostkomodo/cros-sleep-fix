#!/bin/bash

# Check if the lid is closed. The path might be LID or LID0, so * handles both.
if grep -q "closed" /proc/acpi/button/lid/*/state; then
    # If the lid is closed, initiate a shutdown.
    /usr/sbin/shutdown now "System started with lid closed, shutting down."
fi
