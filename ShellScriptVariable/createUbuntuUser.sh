#!/bin/bash
#

read -p "Enter user name: " username

sudo useradd -m  $username

echo "New user add"
