#!/bin/bash
set -e

echo "Installing SUPERFETCH... V1.0"

# Install binary
sudo install -Dm755 superfetch /usr/local/bin/superfetch

# Create config directory
mkdir -p ~/.config/superfetch

# Copy example config if it doesn't exist
if [[ ! -f ~/.config/superfetch/config.sh ]]; then
	cp config/config.sh.example ~/.config/superfetch/config.sh
	echo "Config file created at ~/.config/superfetch/config.sh"
fi

echo "SUPERFETCH installed successfully!"
echo "Run 'superfetch' to start using it. Open the config file to edit the workings of your new fetch"

