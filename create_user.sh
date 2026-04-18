#!/bin/bash

while [[ "$#" -gt 0 ]]; do
    case $1 in
        -u) username="$2"; shift ;;
        -g) group="$2"; shift ;;
        -rn) realname="$2"; shift ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# Create user
sudo useradd -m -g "$group" -c "$realname" "$username"

# Set password interactively
sudo passwd "$username"

echo "User $username created successfully."
