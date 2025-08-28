#!/bin/bash

read -p "Enter the file to encrypt: " input_file
output_file="${input_file}.enc"

if [[ ! -f "$input_file" ]]; then
    echo "Error: Input file '$input_file' not found."
    exit 1
fi

echo "Encrypting '$input_file'..."
openssl enc -aes-256-cbc -salt -in "$input_file" -out "$output_file"
echo "File encrypted to '$output_file'."
