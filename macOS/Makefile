APP_NAME := Notepad==
APP_BUNDLE := dist/$(APP_NAME).app
SOURCE := ../src/$(APP_NAME).py
VERSION := 5.4.2
ARCH ?= $(shell uname -m)

GETTEXT_PREFIX ?= /opt/gettext
TCL_TK_PREFIX ?= /opt/tcl-tk
-include .configured.mk

export LDFLAGS := -L$(GETTEXT_PREFIX)/lib -lintl
export CPPFLAGS := -I$(GETTEXT_PREFIX)/include

.PHONY: all build post-build install uninstall uninstall-upgrade clean dist upgrade sign check-config

all: build

build: check-config
	@set -e; \
	rm -rf "$(APP_BUNDLE)"; \
	tcl_tk_library_dir="$$(pwd)/build/tcl-tk/lib"; \
	rm -rf "$$tcl_tk_library_dir"; \
	mkdir -p "$$(dirname "$$tcl_tk_library_dir")"; \
	cp -RL "$(TCL_TK_PREFIX)/lib" "$$(dirname "$$tcl_tk_library_dir")/"; \
	chmod -R u+w "$$tcl_tk_library_dir"; \
	spellchecker_resources="$$(python3 -c 'import os, spellchecker; print(os.path.join(os.path.dirname(spellchecker.__file__), "resources"))')"; \
	test -d "$$spellchecker_resources" || { echo "pyspellchecker resources were not found." >&2; exit 1; }; \
	test -d "$$tcl_tk_library_dir/tcl8.6" || { echo "Tcl 8.6 files were not found." >&2; exit 1; }; \
	test -d "$$tcl_tk_library_dir/tk8.6" || { echo "Tk 8.6 files were not found." >&2; exit 1; }; \
	ARCH="$(ARCH)" nuitka --standalone --output-dir=dist \
		--include-module=tkinter \
		--include-data-dir="$$spellchecker_resources=spellchecker/resources" \
		--enable-plugin=tk-inter \
		--tcl-library-dir="$$tcl_tk_library_dir" \
		--tk-library-dir="$$tcl_tk_library_dir" \
		--macos-create-app-bundle \
		--macos-target-arch="$(ARCH)" \
		--macos-app-icon=Notepad.png \
		--macos-app-name="$(APP_NAME)" \
		--macos-signed-app-name=com.matthewyang.NotepadEE \
		--macos-app-version="$(VERSION)" \
		"$(SOURCE)"
	$(MAKE) post-build

check-config:
	@test -f .configured || { echo "Run ./configure before building." >&2; exit 1; }

post-build:
	@test -d "$(APP_BUNDLE)/Contents/MacOS" || { echo "Nuitka did not create $(APP_BUNDLE)." >&2; exit 1; }
	mkdir -p "$(APP_BUNDLE)/Contents/Resources"
	@for directory in tk-files tcl-files; do \
		macos_dir="$(APP_BUNDLE)/Contents/MacOS/$$directory"; \
		resources_dir="$(APP_BUNDLE)/Contents/Resources/$$directory"; \
		if [ -d "$$macos_dir" ]; then \
			mv "$$macos_dir" "$$resources_dir"; \
		elif [ ! -d "$$resources_dir" ]; then \
			echo "Nuitka did not bundle $$directory." >&2; exit 1; \
		fi; \
	done
	@test -d "$(APP_BUNDLE)/Contents/Resources/tcl-files/tcl8.6" || { echo "Bundled Tcl 8.6 files are missing." >&2; exit 1; }
	@test -d "$(APP_BUNDLE)/Contents/Resources/tk-files/tk8.6" || { echo "Bundled Tk 8.6 files are missing." >&2; exit 1; }
	cp Info.plist "$(APP_BUNDLE)/Contents/Info.plist"
	cd "$(APP_BUNDLE)/Contents/MacOS" && \
		ln -sfn ../Resources/tk-files tk-files && \
		ln -sfn ../Resources/tcl-files tcl-files && \
		ln -sfn ../Resources/tcl-files/tcl8.6 tcl8.6 && \
		ln -sfn ../Resources/tk-files/tk8.6 tk8.6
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
	rm -f "$(APP_NAME).spec" nuitka-crash-report*.xml

dist: clean
	tar -czf NotepadEE-macOS-src.tar.gz --exclude=dist --exclude=build .

upgrade: uninstall-upgrade install

sign:
	@printf "Certificate name: "; read -r CERTIFICATE; \
	sudo codesign --force --deep --sign "$$CERTIFICATE" "$(APP_BUNDLE)"
