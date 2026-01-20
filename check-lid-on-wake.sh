#!/bin/bash

# Wait 2 seconds to ensure the system is fully awake before checking
sleep 2

# Check if the lid state is "closed"
if grep -q "closed" /proc/acpi/button/lid/*/state; then
    # If it is, command the system to go back to sleep (suspend)
    /usr/sbin/systemctl suspend
fi
