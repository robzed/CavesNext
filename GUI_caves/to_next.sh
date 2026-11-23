#!/bin/zsh
set -e
EMULATOR_DIR=/Users/rob/Current_Projects/Spectrum_Next/emulators
ZXNEXT_IMAGE_FILE=${EMULATOR_DIR}/zxnext_uk_hosted_2gb_April2026/cspect-next-2gb.img          
HDFMONKEY=${EMULATOR_DIR}/hdfm-0-5-7-1-jjjs/macos-mn/hdfmonkey 
echo
read -s -k '?Did you remount? Press any key to continue.'

$HDFMONKEY put $ZXNEXT_IMAGE_FILE next.fth /home/caves/
echo
echo /home/caves contains:
echo
$HDFMONKEY ls $ZXNEXT_IMAGE_FILE /home/caves/
echo

# also see https://github.com/remy/dotfiles/blob/7d273d804c7e01f90426c2cf8ecfe37ac758fd63/.functions
