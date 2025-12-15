#!/bin/bash

# Secure Password Generator
# Author: Maleesha Madushanka

echo "🔐 Secure Password Generator"
echo "----------------------------"

# Ask user for password length
read -p "Enter password length: " LENGTH

# Validate input
if ! [[ "$LENGTH" =~ ^[0-9]+$ ]] || [ "$LENGTH" -le 0 ]; then
  echo "❌ Please enter a valid positive number"
  exit 1
fi

# Generate password
PASSWORD=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+=' < /dev/urandom | head -c "$LENGTH")

echo ""
echo "✅ Generated Password:"
echo "$PASSWORD"
