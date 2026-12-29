U="https://github.com"
R="arkuid/padavan-ng-test-2.git"
git clone --depth 1 "$U/$R" /tmp/c20src

BOARD_DIR=$(find /tmp/c20src -type d -iname "*c20*" | grep -i "boards" | head -n 1)
echo "Found board dir: $BOARD_DIR"

mkdir -p padavan-ng/trunk/configs/boards/TP-LINK/ARCHER-C20-V4
cp -rf "$BOARD_DIR"/* padavan-ng/trunk/configs/boards/TP-LINK/ARCHER-C20-V4/
cp -rf /tmp/c20src/trunk/tools/mktplinkfw* padavan-ng/trunk/tools/ 2>/dev/null || :
sed -i 's/16Mmtk/8Mmtk/g' padavan-ng/trunk/configs/boards/TP-LINK/ARCHER-C20-V4/* 2>/dev/null || :
sed -i 's/"firmware"/"Firmware"/g' padavan-ng/trunk/configs/boards/TP-LINK/ARCHER-C20-V4/partitions.config 2>/dev/null || :
