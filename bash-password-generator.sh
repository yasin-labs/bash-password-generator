#!/bin/bash

read -p "Length: " len

if [[ -z "$len" || ! "$len" =~ ^[0-9]+$ ]]; then
	echo "Error: enter a valid number"
	exit 1
fi

if (( len < 4 )); then
	echo "Too short (min 4)"
	exit 1
elif (( len > 64 )); then
	echo "Too long (max 64)"
	exit 1
fi

read -p "Include symbols? (y/n): " sym


if [[ $sym == "y" ]]; then
	chars='A-Za-z0-9!@#$%^&*'
else
	chars='A-Za-z0-9'
fi


password=$(tr -dc "$chars" < /dev/urandom | head -c "$len")

	echo "==================="
sleep 1
	echo "Generated password:"
sleep 1
	echo "==================="
sleep 1
	echo "$password"
sleep 1
	echo "==================="
