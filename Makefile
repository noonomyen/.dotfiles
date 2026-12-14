CONFIG_DIR ?= $(HOME)/.config

.PHONY: install install-polkit install-udev install-pacman-hook

install: install-polkit
	mkdir -p $(CONFIG_DIR)
	cp -a .config/. $(CONFIG_DIR)/

install-polkit:
	sudo install -m 644 etc/polkit-1/rules.d/50-networkmanager.rules /etc/polkit-1/rules.d/

install-udev:
	sudo install -m 644 etc/udev/rules.d/99-gpu-symlinks.rules /etc/udev/rules.d/
	sudo udevadm control --reload-rules
	sudo udevadm trigger -s drm

install-pacman-hook:
	sudo install -Dm 644 etc/pacman.d/hooks/virt-manager-no-sync-modifiers.hook /etc/pacman.d/hooks/virt-manager-no-sync-modifiers.hook
	sudo install -Dm 644 etc/pacman.d/patches/virt-manager-no-sync-modifiers.patch /etc/pacman.d/patches/virt-manager-no-sync-modifiers.patch
