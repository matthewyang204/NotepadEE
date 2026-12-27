APP_NAME := Notepad==
APP_BUNDLE := dist/$(APP_NAME).app
SOURCE := ../src/$(APP_NAME).py

GETTEXT_PREFIX ?= /opt/gettext
-include .configured.mk

export LDFLAGS := -L$(GETTEXT_PREFIX)/lib -lintl
export CPPFLAGS := -I$(GETTEXT_PREFIX)/include

.PHONY: all build post-build install uninstall uninstall-upgrade clean dist upgrade sign check-config

all: build

build: check-config
	@set -e; \
	spellchecker_resources="$$(python3 -c 'import os, spellchecker; print(os.path.join(os.path.dirname(spellchecker.__file__), "resources"))')"; \
	test -d "$$spellchecker_resources" || { echo "pyspellchecker resources were not found." >&2; exit 1; }; \
	mkdir -p build; \
	sips -s format icns Notepad.png --out build/Notepad.icns >/dev/null; \
	python3 -m PyInstaller --noconfirm --clean \
		--distpath dist --workpath build/work --specpath build \
		--windowed --name "$(APP_NAME)" \
		--icon build/Notepad.icns \
		--osx-bundle-identifier com.matthewyang.NotepadEE \
		--add-data "$$spellchecker_resources:spellchecker/resources" \
		--hidden-import=tkinter \
		--hidden-import=spellchecker \
		--collect-submodules=spellchecker \
		"$(SOURCE)"
	$(MAKE) post-build

check-config:
	@test -f .configured || { echo "Run ./configure before building." >&2; exit 1; }

post-build:
	@test -d "$(APP_BUNDLE)/Contents/MacOS" || { echo "PyInstaller did not create $(APP_BUNDLE)." >&2; exit 1; }
	cp Info.plist "$(APP_BUNDLE)/Contents/Info.plist"
	cp build/Notepad.icns "$(APP_BUNDLE)/Contents/Resources/Icons.icns"
	cp -R scripts "$(APP_BUNDLE)/Contents/Resources/"
	chmod +x "$(APP_BUNDLE)"/Contents/Resources/scripts/*

install:
	sudo mv "$(APP_BUNDLE)" /Applications/
	@echo "Install successful."

uninstall:
	sudo rm -rf "/Applications/$(APP_NAME).app" ~/.notepadee
	@echo "Uninstalled."

uninstall-upgrade:
	sudo rm -rf "/Applications/$(APP_NAME).app"

clean:
	rm -rf dist build
	rm -f "$(APP_NAME).spec"

dist: clean
	tar -czf NotepadEE-macOS-src.tar.gz --exclude=dist --exclude=build .

upgrade: uninstall-upgrade install

sign:
	@printf "Certificate name: "; read -r CERTIFICATE; \
	sudo codesign --force --deep --sign "$$CERTIFICATE" "$(APP_BUNDLE)"
