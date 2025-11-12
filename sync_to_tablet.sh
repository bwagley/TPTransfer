#!/bin/bash

# Default values
TABLET_IP=""
PORT="2222"

# Parse command line options
while getopts "i:p:h" opt; do
    case $opt in
        i)
            TABLET_IP="$OPTARG"
            ;;
        p)
            PORT="$OPTARG"
            ;;
        h)
            echo "Usage: $0 [-i IP_ADDRESS] [-p PORT]"
            echo "  -i IP_ADDRESS  IP address of Android tablet"
            echo "  -p PORT        SSH port (default: 2222)"
            echo "  -h             Show this help message"
            exit 0
            ;;
        \?)
            echo "Invalid option: -$OPTARG" >&2
            exit 1
            ;;
    esac
done

# Prompt for IP if not provided via command line
if [ -z "$TABLET_IP" ]; then
    read -p "Enter the IP address of your Android tablet: " TABLET_IP
fi

# Validate that an IP was entered
if [ -z "$TABLET_IP" ]; then
    echo "Error: No IP address provided"
    exit 1
fi

# Sync Documents directory to Android tablet
echo "Syncing ./Documents/ to user@${TABLET_IP}:/sdcard/Documents on port ${PORT}..."
rsync -avzL -e "ssh -p ${PORT}" ./Documents/ user@${TABLET_IP}:/sdcard/Documents

# Check if rsync was successful
if [ $? -eq 0 ]; then
    echo "Sync completed successfully!"
else
    echo "Sync failed. Please check your connection and try again."
    exit 1
fi
