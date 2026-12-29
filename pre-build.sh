sudo rm -rf /usr/share/dotnet /usr/local/lib/android /opt/ghc /opt/hostedtoolcache/CodeQL /usr/local/share/boost /usr/local/share/powershell
sudo docker system prune -af || :
sudo apt-get clean
df -h

U="https://github.com"
R="xmurph/padavan-ng.git"
git clone --depth 1 "$U/$R" /tmp/c20src

BOARD_DIR=$(find /tmp/c20src -type d -iname "*C20-V4*" | grep -i "boards" | head -n 1)
echo "Found board dir: $BOARD_DIR"

mkdir -p padavan-ng/trunk/configs/boards/TP-LINK/TL_C20-V4
cp -rf "$BOARD_DIR"/* padavan-ng/trunk/configs/boards/TP-LINK/TL_C20-V4/
rm -rf /tmp/c20src
