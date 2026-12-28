#!/usr/bin/env bash

echo "Setting up arm64 ccache for Nuitka to use..."

if [ -f "$HOME/Library/Caches/Nuitka/downloads/ccache/v4.2.1/ccache" ]; then
    echo "ccache already exists, no need to set up, exiting..."
    exit 0
fi

mkdir -p $HOME/Library/Caches/Nuitka/downloads/ccache/v4.2.1
cd $HOME/Library/Caches/Nuitka/downloads/ccache/v4.2.1
rm -rf * .*
wget "https://github.com/matthewyang204/NotepadEE/releases/download/ccache-v4.2.1-arm64-macOS-build1/ccache-v4.2.1-arm64-apple-darwin.zip"
unzip ccache-v4.2.1-arm64-apple-darwin.zip
mv ccache extract
mv extract/* ./
rm -rf extract
