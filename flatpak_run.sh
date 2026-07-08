#!/usr/bin/env bash

APP_ID="io.github.arcanelock.gwe"

flatpak uninstall "${APP_ID}" -y
./build.sh -fl -fb -fi
flatpak run "${APP_ID}" --debug
