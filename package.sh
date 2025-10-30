#!/bin/sh
set -e

PLUGIN_ID=$(jq -r '.KPlugin.Id' package/metadata.json)
VERSION=$(jq -r '.KPlugin.Version' package/metadata.json)

SCRIPT_FILE="${PLUGIN_ID}-v${VERSION}-qml.kwinscript"

rm -f "$SCRIPT_FILE"
cd package
zip -r "../$SCRIPT_FILE" ./* > /dev/null