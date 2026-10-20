#!/bin/bash

# wget -qO - https://raw.githubusercontent.com/popking159/ArabicSavior/refs/heads/main/myinstaller.sh -O - | /bin/sh
######### Only These two lines to edit with new version #####
version=2.9
#############################################################
PLUGINPATH='/usr/lib/enigma2/python/Plugins/Extensions/ArabicSavior'

# Terminal Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

log() {
    # Automatically colorize based on the log tag
    case "$1" in
        *\[INFO\]*) echo -e "${CYAN}$1${NC}" ;;
        *\[OK\]*) echo -e "${GREEN}$1${NC}" ;;
        *\[WARN\]*) echo -e "${YELLOW}$1${NC}" ;;
        *\[ERROR\]*) echo -e "${RED}$1${NC}" ;;
        *) echo -e "$1" ;;
    esac
}

echo -e "${GREEN}=========================================================${NC}"
echo -e "${GREEN}         ArabicSavior v${version} INSTALLER UTILITY              ${NC}"
echo -e "${GREEN}=========================================================${NC}"

# Download and install plugin
cd /tmp || exit
set -e
rm -rf *ArabicSavior* > /dev/null 2>&1

log "[INFO] Backing up keymap.xml..."
cp -f $PLUGINPATH/keymap.xml /tmp > /dev/null 2>&1 || true

# Download the specific tarball using the raw URL provided
log "[INFO] Downloading main plugin tree archive..."
wget -q --no-check-certificate -O main.tar.gz https://github.com/popking159/ArabicSavior/raw/refs/heads/main/main.tar.gz

if [ -f '/tmp/main.tar.gz' ]; then
    log "[INFO] Removing old installation..."
    opkg remove enigma2-plugin-extensions-arabicsavior > /dev/null 2>&1 || true
    rm -rf $PLUGINPATH > /dev/null 2>&1
fi

# Extract the downloaded tarball
log "[INFO] Extracting payload contents..."
tar -xf main.tar.gz

# Handle both possible extraction directory structures
if [ -d "main/usr" ]; then
    cp -rf main/usr /
elif [ -d "usr" ]; then
    cp -rf usr /
fi

# Cleanup temp files
rm -rf *ArabicSavior* > /dev/null 2>&1
rm -rf main.tar.gz main usr > /dev/null 2>&1

log "[INFO] Restoring keymap.xml..."
cp -f /tmp/keymap.xml $PLUGINPATH > /dev/null 2>&1 || true
set +e
cd ..
sync

### Check if plugin installed correctly
if [ ! -d "$PLUGINPATH" ]; then
    log "[ERROR] Something went wrong .. Plugin not installed"
    exit 1
fi

sync
echo -e "${GREEN}#########################################################${NC}"
echo -e "${GREEN}#      ArabicSavior INSTALLED SUCCESSFULLY              #${NC}"
echo -e "${GREEN}#                  mfaraj57  &  RAED                    #${NC}"              
echo -e "${GREEN}#                    support                            #${NC}"
echo -e "${GREEN}#   https://www.tunisia-sat.com/forums/threads/3896466/ #${NC}"
echo -e "${GREEN}#########################################################${NC}"

exit 0
