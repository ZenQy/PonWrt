#!/usr/bin/env bash

# 替换默认主题,并移除其他主题依赖
sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' package/feeds/luci/luci-light/Makefile
# sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' package/feeds/luci/luci-nginx/Makefile
# sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' package/feeds/luci/luci-ssl-nginx/Makefile

# 添加第三方仓库
mkdir -p package/custom
cd package/custom

# 保留需要的软件
if [ $ADD_PLUGIN ]; then

  echo "✅ momo"
  git clone --depth=1 https://github.com/nikkinikki-org/OpenWrt-momo
  echo "CONFIG_PACKAGE_luci-i18n-momo-zh-cn=y" >> ../../.config
  echo "CONFIG_PACKAGE_luci-app-momo=y" >> ../../.config
  echo "CONFIG_PACKAGE_momo=y" >> ../../.config
  echo "CONFIG_PACKAGE_sing-box-tiny=y" >> ../../.config
  echo "# CONFIG_SING_BOX_TINY_BUILD_ACME is not set" >> ../../.config
  echo "CONFIG_SING_BOX_TINY_BUILD_GVISOR=y" >> ../../.config
  echo "CONFIG_SING_BOX_TINY_BUILD_QUIC=y" >> ../../.config
  echo "CONFIG_SING_BOX_TINY_BUILD_TAILSCALE=y" >> ../../.config

  # echo "✅ honk"
  # git clone --depth=1 https://github.com/kenzok8/openwrt-honk
  # echo "CONFIG_PACKAGE_luci-app-honk=y" >> ../../.config
  # echo "# CONFIG_KERNEL_DEBUG_INFO_REDUCED is not set" >> ../../.config
  # echo "CONFIG_KERNEL_BPF_EVENTS=y" >> ../../.config
  # echo "CONFIG_KERNEL_CGROUP_BPF=y" >> ../../.config
  # echo "CONFIG_KERNEL_DEBUG_INFO=y" >> ../../.config
  # echo "CONFIG_KERNEL_DEBUG_INFO_BTF=y" >> ../../.config
  # echo "CONFIG_KERNEL_DYNAMIC_FTRACE=y" >> ../../.config
  # echo "CONFIG_KERNEL_FUNCTION_TRACER=y" >> ../../.config
  # echo "CONFIG_KERNEL_MODULE_ALLOW_BTF_MISMATCH=y" >> ../../.config
  # echo "CONFIG_KERNEL_NAMESPACES=y" >> ../../.config
  # echo "CONFIG_KERNEL_NET_NS=y" >> ../../.config
  # echo "CONFIG_PACKAGE_curl=y" >> ../../.config
  # CFG=../base-files/files/etc/rc.local
  # sed -i '/exit 0/d' $CFG
  # echo 'mountpoint -q /sys/fs/bpf || mount -t bpf bpffs /sys/fs/bpf' >> $CFG
  # echo 'exit 0' >> $CFG

  # echo "✅ timecontrol"
  # git clone --depth=1 https://github.com/gaobin89/luci-app-timecontrol
  # echo "CONFIG_PACKAGE_luci-app-timecontrol=y" >> ../../.config

  # echo "✅ adguardhome"
  # git clone --depth=1 https://github.com/MinimaxFlora/luci-app-adguardhome
  # rm -rf ../feeds/luci/luci-app-adguardhome
  # echo "CONFIG_PACKAGE_luci-i18n-adguardhome-zh-cn=y" >> ../../.config
  # echo "CONFIG_PACKAGE_luci-app-adguardhome=y" >> ../../.config
  # echo "CONFIG_PACKAGE_adguardhome=y" >> ../../.config

  # echo "✅ smartdns"
  # git clone --depth=1 https://github.com/pymumu/luci-app-smartdns
  # rm -rf ../feeds/luci/luci-app-smartdns
  # echo "CONFIG_PACKAGE_luci-app-smartdns=y" >> ../../.config
  # echo "CONFIG_PACKAGE_luci-app-smartdns_INCLUDE_smartdns_ui=y" >> ../../.config

fi

echo "✅ pon-status + natmode"
git clone --depth=1 https://github.com/qwe-qaq/luci-app
echo "CONFIG_PACKAGE_luci-app-pon-status=y" >> ../../.config
echo "CONFIG_PACKAGE_luci-app-natmode=y" >> ../../.config

echo "✅ airoha-npu"
git clone --depth=1 https://github.com/luanmuc/luci-app-airoha-npu
echo "CONFIG_PACKAGE_luci-app-airoha-npu=y" >> ../../.config
echo "CONFIG_PACKAGE_luci-i18n-airoha-npu-zh-cn=y" >> ../../.config
PODIR="luci-app-airoha-npu/po"
if [ -f "$PODIR/zh_Hans/luci-app-airoha-npu.po" ]; then
  grep -q '^"Language:' "$PODIR/zh_Hans/luci-app-airoha-npu.po" || \
    sed -i 's/^msgstr ""$/msgstr ""\n"Language: zh_Hans\\n"/' "$PODIR/zh_Hans/luci-app-airoha-npu.po"
  mv "$PODIR/zh_Hans/luci-app-airoha-npu.po" "$PODIR/zh_Hans/airoha-npu.po"
  echo "✅ po 改名: luci-app-airoha-npu.po -> airoha-npu.po（luci.mk 按 LUCI_BASENAME 查找）"
fi

##====================分隔符====================##

cd ../base-files/files

CFG=bin/config_generate

# 修改机器名称
sed -i 's/ponwrt/PonWrt/g' $CFG
# 修改默认IP
sed -i 's/192.168.1.1/10.0.0.1/g' $CFG
# 修改时区
sed -i "s/'UTC'/'CST-8'\n    set system.@system[-1].zonename='Asia\/Shanghai'/g" $CFG

# 更改默认设置
sed -i '/uci commit/d' $CFG
# NTP
echo "uci -q del system.ntp.server" >> $CFG
echo "uci -q add_list system.ntp.server='ntp.aliyun.com'" >> $CFG
echo "uci -q add_list system.ntp.server='ntp.tencent.com'" >> $CFG
# dnsmasq-DNS
if [ $ADD_PLUGIN ]; then
  # echo "uci -q set dhcp.@dnsmasq[0].port='0'" >> $CFG
  # # smartdns
  # echo "uci -q add smartdns server" >> $CFG
  # echo "uci -q set smartdns.@server[0].enabled='1'" >> $CFG
  # echo "uci -q set smartdns.@server[0].name='阿里'" >> $CFG
  # echo "uci -q set smartdns.@server[0].ip='223.5.5.5'" >> $CFG
  # echo "uci -q add smartdns server" >> $CFG
  # echo "uci -q set smartdns.@server[1].enabled='1'" >> $CFG
  # echo "uci -q set smartdns.@server[1].name='腾讯'" >> $CFG
  # echo "uci -q set smartdns.@server[1].ip='119.29.29.29'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].auto_set_dnsmasq='1'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].ui='1'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].tcp_server='0'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].tls_server='0'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].doh_server='0'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].ipv6_server='0'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].seconddns_tcp_server='0'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].seconddns_enabled='1'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].seconddns_port='5353'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].old_port='53'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].old_enabled='1'" >> $CFG
  # echo "uci -q set smartdns.@smartdns[0].old_auto_set_dnsmasq='1'" >> $CFG
else
  echo "uci -q add_list dhcp.@dnsmasq[0].server='223.5.5.5'" >> $CFG
  echo "uci -q add_list dhcp.@dnsmasq[0].server='119.29.29.29'" >> $CFG
fi
echo "uci -q del dhcp.@dnsmasq[0].dns_redirect" >> $CFG
# dnsmasq-DHCP
echo "uci -q add dhcp host" >> $CFG
echo "uci -q set dhcp.@host[0].name='JDBox_HouYi'" >> $CFG
echo "uci -q set dhcp.@host[0].ip='10.0.0.111'" >> $CFG
echo "uci -q add_list dhcp.@host[0].mac='dc:d8:7c:51:12:12'" >> $CFG
# 网络
echo "uci -q del network.wan" >> $CFG
echo "uci -q set network.wan='interface'" >> $CFG
echo "uci -q set network.wan.device='pon0.41'" >> $CFG
echo "uci -q set network.wan.proto='pppoe'" >> $CFG
echo "uci -q set network.wan.username='15955067171'" >> $CFG
echo "uci -q set network.wan.password='00700196'" >> $CFG
echo "uci -q set network.wan.norelease='1'" >> $CFG
echo "uci -q del network.globals.ula_prefix" >> $CFG
echo "uci -q del network.wan6" >> $CFG
echo "uci -q add_list network.lan.dns='10.0.0.1'" >> $CFG
# PON
echo "uci -q set pon.line0.mode='xgpon'" >> $CFG
echo "uci -q set pon.line0_omci.loid='34550140977430000000'" >> $CFG

echo "uci commit" >> $CFG

# repositories
echo "sed -i '/pon/d' /etc/apk/repositories.d/distfeeds.list" >> $CFG

# 添加 环境变量
sed -i "19aexport TERM=xterm" etc/profile

# 修改root密码
# sed -i "/root/d" etc/shadow
# echo 'root:$5$JuUAcy1OfW7hdOQz$/haSm.ZEJQJy9WCZZSYw8OgHCgDxR/kyL7oVtJKk7o6:20759:0:99999:7:::' >> etc/shadow

# authorized_keys
mkdir -p etc/dropbear
echo 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBCm/fzBKSSrwR8taYQURb/0p21tBpk6QCL9JviqUOvj zenith@linux' > etc/dropbear/authorized_keys

echo "🎉 diy.sh 执行完毕"
exit 0
