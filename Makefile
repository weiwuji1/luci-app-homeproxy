# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2022-2023 ImmortalWrt.org

include $(TOPDIR)/rules.mk

LUCI_TITLE:=The modern ImmortalWrt proxy platform for ARM64/AMD64
LUCI_PKGARCH:=all
LUCI_DEPENDS:= \
	+sing-box \
	+firewall4 \
	+kmod-nft-tproxy \
	+ucode-mod-digest

PKG_NAME:=luci-app-homeproxy

# sing-box 用户/组由 sing-box 包创建（其 Makefile 里 USERID:=sing-box=5566:sing-box=5566），
# 本包启动时要用它做 chown / ujail。部分 apk 镜像打包时漏了创建，这里按同样的 UID/GID
# 再声明一次（add_group_and_user 是幂等的，已存在不会覆盖），init 脚本里还有运行时兜底。
USERID:=sing-box=5566:sing-box=5566

define Package/luci-app-homeproxy/conffiles
/etc/config/homeproxy
/etc/homeproxy/certs/
/etc/homeproxy/ruleset/
/etc/homeproxy/resources/direct_list.txt
/etc/homeproxy/resources/proxy_list.txt
endef

include $(TOPDIR)/feeds/luci/luci.mk

# call BuildPackage - OpenWrt buildroot signature
