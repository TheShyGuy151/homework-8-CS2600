#!/bin/bash

while IFS=, read -r username group realname
do
    # Skip header
    if [[ "$username" == "username" ]]; then
        continue
    fi

    echo "Creating user: $username"

    sudo useradd -m -g "$group" -c "$realname" "$username"
    echo "$username:password" | sudo chpasswd

done < users.csv
