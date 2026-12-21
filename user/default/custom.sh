#!/bin/bash
echo "=============================================="
echo "Running custom commands"
if [ -d "$DK_PROFILE/source" ]; then
    echo "Applying profile source overlay from $DK_PROFILE/source"
    cp -a "$DK_PROFILE/source/." .
fi
if [ -f files/etc/apk/repositories.d/distfeeds.list ]; then
    echo "Routing user-space package feeds through the ImmortalWrt mirror"
    sed -i -E '\#downloads\.openwrt\.org/snapshots/packages/[^/]+/(packages|luci|routing|telephony)/packages\.adb$#d' \
        files/etc/apk/repositories.d/distfeeds.list
fi
mv files/overview.js feeds/luci/applications/luci-app-attendedsysupgrade/htdocs/luci-static/resources/view/attendedsysupgrade/overview.js
mv files/902-pfring-fix.patch feeds/packages/libs/libpfring/patches/902-pfring-fix.patch
mkdir -p feeds/luci/modules/luci-mod-status/patches
mv files/998-single-wiphy.patch feeds/luci/modules/luci-mod-status/patches/998-single-wiphy.patch
find files/etc/uci-defaults -type f -exec chmod 0755 {} + 2>/dev/null || true
echo "=============================================="
