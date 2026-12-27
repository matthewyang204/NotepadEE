# Notepad== macOS Version
This is the repository for the macOS version of this software.

Main repository: https://www.github.com/matthewyang204/NotepadEE

Any Mac capable of running Python 3.4 works for building. Therefore, your Mac must be capable of running OS X 10.5 Leopard or later, as it is the earliest version of macOS supported by Python 3.4.

Hackintoshes are supported.

I have separate binaries for Intel and Apple Silicon macs. Please download the correct one. I have signed it with a self-signed signature and can't afford the full Apple Developer notarization. On macOS Sonoma or below, you can bypass the warnings by right-clicking the app and selecting "Open". On macOS Sequioa or later, you will need to disable Gatekeeper entirely by running `sudo spctl --master-disable` and then selecting "Anywhere" at the bottom of the Privacy & Security section of the settings in the "Allow apps from" setting. Alternatively, you may want to use homebrew. 

To use it, first, tap my homebrew repo by running `brew tap matthewyang204/homebrew-formulae-casks`. After this, you can install the cask with `brew install --cask --no-quarantine notepadee`.

All of the prebuilt binaries provided in the README support macOS Catalina or newer.

# Signing info for prebuilt binaries:
- Self-signed signature
- Name of signature is "Matthew Yang"

# Build requirements
- macOS with Python 3.4 or newer, `make`, gettext, and Tcl/Tk 8.6
- `configure` installs the Python packages listed in this directory's requirements file

# Build instructions
1. Clone the repository and navigate to its `macOS` directory.
2. Run `./autogen.sh` to configure and build for the host architecture, or pass `--arch=x86_64` or `--arch=arm64`.
3. Install the completed app with `sudo make install`.

The macOS build uses its own Makefile, configure script, dependencies, and assets. It builds the shared application source directly and does not copy or patch the Linux build files. The post-build step still adjusts the Nuitka app bundle to place Tcl/Tk files and helper scripts in the expected locations.

To configure nonstandard dependency locations, pass `--gettext=PREFIX` and/or `--tcl-tk=PREFIX` to `./autogen.sh`. Use `./autogen.sh clean` to remove build output or `./autogen.sh rebuild` to configure and build from scratch.
