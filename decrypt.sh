#!/bin/bash

read -p "Enter the file to decrypt: " input_file
output_file="${input_file%.enc}" # Removes .enc extension

if [[ ! -f "$input_file" ]]; then
    echo "Error: Input file '$input_file' not found."
    exit 1
fi

echo "Decrypting '$input_file'..."
openssl enc -d -aes-256-cbc -in "$input_file" -out "$output_file"
echo "File decrypted to '$output_file'."
