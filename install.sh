#!/bin/sh
set -e

PLUGIN_ID=$(jq -r '.KPlugin.Id' package/metadata.json)
VERSION=$(jq -r '.KPlugin.Version' package/metadata.json)

kpackagetool6 --type=KWin/Script -i package