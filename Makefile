.PHONY: install uninstall

install:
	bash install.sh

uninstall:
	sudo rm -f /usr/local/bin/superfetch
	rm -rf ~/.config/superfetch
	@echo "SUPERFETCH uninstalled"

