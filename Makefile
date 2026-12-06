#@author Fred Brooker <git@gscloud.cz>
MAKEFLAGS += --no-print-directory

# xterm colors
B := \e[0;1m
L := \e[0;2m
R := \e[0m
GREEN  := \e[0;32m
RED    := \e[0;31m
YELLOW := \e[0;33m
BLUE   := \e[0;34m

all: info
info:
	@echo "\e[1;32m♥️ Ubuntu Server Installer \e[0;1m"
	@echo ""
	@echo "\e${B}node22${R}\t - Node.js v22 (snap)"
	@echo "\e${B}node24${R}\t - Node.js v24 (snap)"
	@echo "\e${B}node26${R}\t - Node.js v26 (snap)"
	@echo ""
	@echo "\e${B}composer${R} - PHP Composer"
	@echo "\e${B}php82${R}\t - PHP v8.2 (repo)"
	@echo "\e${B}php84${R}\t - PHP v8.4 (repo)"
	@echo "\e${B}php85${R}\t - PHP v8.5 (repo)"
	@echo "\e${B}php86${R}\t - PHP v8.6 (repo)"
	@echo ""
	@echo "\e${B}go${R}\t - Go (online)"
	@echo "\e${B}goapps${R}\t - Go apps (repo)"
	@echo "\e${B}rust${R}\t - Rust (online)"
	@echo "\e${B}rustapps${R} - Rust apps (repo)"

go:
	@sudo bash ./bin/go.sh
goapps:
	@bash ./bin/apps-go.sh

rust:
	@bash ./bin/rust.sh
rustapps:
	@bash ./bin/apps-rust.sh

composer:
	@sudo bash ./bin/composer.sh

php82:
	@sudo bash ./bin/php82.sh
php84:
	@sudo bash ./bin/php84.sh
php85:
	@sudo bash ./bin/php85.sh
php86:
	@sudo bash ./bin/php86.sh

node22:
	@bash ./bin/nodejs22.sh
node24:
	@bash ./bin/nodejs24.sh
node26:
	@bash ./bin/nodejs26.sh
