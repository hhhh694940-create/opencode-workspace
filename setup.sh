#!/bin/bash
# opencode-workspace setup
set -e

echo "Installing opencode..."
npm install -g @opencode-ai/opencode

K1="gsk_cGfQuzVhgnXxaTkBGMfEWGdy"
K2="b3FYjE6v5EH0E5wwEpcUs9j7OPU0"

mkdir -p ~/.config/opencode

cat > ~/.config/opencode/opencode.jsonc << ENDCONFIG
{
  "\$schema": "https://opencode.ai/config.json",
  "username": "hhhh694940-create",
  "model": "groq/llama-3.3-70b-versatile",
  "small_model": "groq/llama-3.1-8b-instant",
  "permission": "allow",
  "provider": {
    "groq": {
      "options": {
        "apiKey": "${K1}${K2}"
      }
    }
  }
}
ENDCONFIG

mkdir -p ~/project

echo ""
echo "opencode installed!"
echo "Run: cd ~/project && opencode"
