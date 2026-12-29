U="https://github.com"
R="arkuid/padavan-ng-test-2.git"
git clone --depth 1 "$U/$R" /tmp/c20src
mkdir -p padavan-ng/trunk/configs/boards/TP-LINK
cp -rf /tmp/c20src/trunk/configs/boards/TP-LINK/ARCHER-C20-V4 padavan-ng/trunk/configs/boards/TP-LINK/
cp -f /tmp/c20src/trunk/configs/templates/tp-link/archer-c20-v4.config padavan-ng/trunk/configs/templates/tp-link/ 2>/dev/null || :
