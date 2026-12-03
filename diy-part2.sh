#!/bin/bash
#
# Copyright (c) 2022 HowardLeo505
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/HowardLeo505/Actions-HowardWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# Add applications
# Passwall
git clone -b packages --depth=1 https://github.com/xiaorouji/openwrt-passwall.git ./package/lean/passwall_package
git clone -b luci --depth=1 https://github.com/xiaorouji/openwrt-passwall.git ./package/lean/passwall
cp -rf ./package/lean/passwall_package/* ./package/lean/passwall
rm -rf ./package/lean/passwall_package
# Openclash
git clone -b master --depth=1 https://github.com/vernesong/OpenClash.git ./package/openclash
mkdir -p ./package/luci-app-openclash
cp -rf ./package/openclash/luci-app-openclash/* ./package/luci-app-openclash
rm -rf ./package/openclash
# Mosdns
git clone -b master --depth=1 https://github.com/QiuSimons/openwrt-mos ./package/mosdns
# Theme Argon
git clone -b master https://github.com/jerrykuku/luci-theme-argon.git ./package/lean/luci-theme-argon
cd ./package/lean/luci-theme-argon
git checkout v3.2.0
cd ../../../
# TurboACC
curl -sSL https://raw.githubusercontent.com/mufeng05/turboacc/main/add_turboacc.sh -o add_turboacc.sh && bash add_turboacc.sh
# Modify default IP
sed -i 's/192.168.1.1/10.10.10.10/g' package/base-files/files/bin/config_generate
# Modify default Hostname
sed -i 's/OpenWrt/HowardWrt/g' package/base-files/files/bin/config_generate