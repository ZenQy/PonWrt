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

  CFG=../base-files/files/bin/config_generate

  echo "✅ ZenQy/openwrt-pkgs"
  git clone --depth=1 https://github.com/ZenQy/openwrt-pkgs

  echo "CONFIG_PACKAGE_luci-app-sing-box=y" >> ../../.config
  echo "CONFIG_PACKAGE_sing-box-dashboard=y" >> ../../.config

  echo "CONFIG_PACKAGE_mcis=y" >> ../../.config

  echo "CONFIG_PACKAGE_monitor-agent=y" >> ../../.config
  echo "echo 'SERVER=https://s.940940.xyz' > /etc/monitor-agent/config" >> $CFG
  echo "echo 'TOKEN=d8bd61606eb177728fb827ed88c65046319562f28974f95e7c43f64f601e4d35' >> /etc/monitor-agent/config" >> $CFG
  echo "/etc/init.d/monitor-agent start" >> $CFG
  echo "/etc/init.d/monitor-agent enable" >> $CFG

  # echo "✅ momo"
  # git clone --depth=1 https://github.com/nikkinikki-org/OpenWrt-momo
  # echo "CONFIG_PACKAGE_luci-i18n-momo-zh-cn=y" >> ../../.config
  # echo "CONFIG_PACKAGE_luci-app-momo=y" >> ../../.config
  # echo "CONFIG_PACKAGE_momo=y" >> ../../.config
  # echo "CONFIG_PACKAGE_sing-box=y" >> ../../.config
  # echo "uci -q set momo.config.core_only='1'" >> $CFG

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

  # echo "✅ timecontrol"
  # git clone --depth=1 https://github.com/gaobin89/luci-app-timecontrol
  # echo "CONFIG_PACKAGE_luci-app-timecontrol=y" >> ../../.config

  echo "✅ smartdns"
  git clone --depth=1 https://github.com/pymumu/luci-app-smartdns
  rm -rf ../feeds/luci/luci-app-smartdns
  echo "CONFIG_PACKAGE_luci-app-smartdns=y" >> ../../.config
  echo "CONFIG_PACKAGE_luci-app-smartdns_INCLUDE_smartdns_ui=y" >> ../../.config
  echo "uci -q del dhcp.@dnsmasq[0].dns_redirect" >> $CFG
  echo "uci -q set dhcp.@dnsmasq[0].port='0'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].enabled='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].auto_set_dnsmasq='0'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].ui='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].tcp_server='0'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].tls_server='0'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].doh_server='0'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].ipv6_server='0'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].bind_device='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].dualstack_ip_selection='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].serve_expired='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].cache_persist='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].resolve_local_hostnames='1'" >> $CFG
  echo "uci -q set smartdns.@smartdns[0].force_https_soa='1'" >> $CFG
  echo "uci -q add smartdns server" >> $CFG
  echo "uci -q set smartdns.@server[0].enabled='1'" >> $CFG
  echo "uci -q set smartdns.@server[0].name='alidns'" >> $CFG
  echo "uci -q set smartdns.@server[0].ip='https://223.5.5.5/dns-query'" >> $CFG
  echo "uci -q set smartdns.@server[0].type='https'" >> $CFG
  echo "uci -q add smartdns server" >> $CFG
  echo "uci -q set smartdns.@server[1].enabled='1'" >> $CFG
  echo "uci -q set smartdns.@server[1].name='doh.pub'" >> $CFG
  echo "uci -q set smartdns.@server[1].ip='https://119.29.29.29/dns-query'" >> $CFG
  echo "uci -q set smartdns.@server[1].type='https'" >> $CFG
  echo "echo 'server 114.114.114.114 -bootstrap-dns' > /etc/smartdns/custom.conf" >> $CFG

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
echo "uci -q set dhcp.@dnsmasq[0].noresolv='1'" >> $CFG
if [ ! $ADD_PLUGIN ]; then
  echo "uci -q add_list dhcp.@dnsmasq[0].server='223.5.5.5'" >> $CFG
  echo "uci -q add_list dhcp.@dnsmasq[0].server='119.29.29.29'" >> $CFG
fi
# dnsmasq-DHCP
echo "uci -q add dhcp host" >> $CFG
echo "uci -q set dhcp.@host[0].name='JDBox_HouYi'" >> $CFG
echo "uci -q set dhcp.@host[0].ip='10.0.0.111'" >> $CFG
echo "uci -q add_list dhcp.@host[0].mac='dc:d8:7c:51:12:12'" >> $CFG
echo "uci -q set dhcp.lan.dns_service='0'" >> $CFG
if [ $ADD_PLUGIN ]; then
  echo "uci -q add_list dhcp.lan.dhcp_option='6,10.0.0.1'" >> $CFG
else
  echo "uci -q add_list dhcp.lan.dhcp_option='6,223.5.5.5'" >> $CFG
fi

# 网络
echo "uci -q del network.wan" >> $CFG
echo "uci -q set network.wan='interface'" >> $CFG
echo "uci -q set network.wan.device='pon0.41'" >> $CFG
echo "uci -q set network.wan.proto='pppoe'" >> $CFG
echo "uci -q set network.wan.username='15955067171'" >> $CFG
echo "uci -q set network.wan.password='00700196'" >> $CFG
echo "uci -q set network.wan.norelease='1'" >> $CFG
echo "uci -q set network.wan.keepalive='5 15'" >> $CFG
echo "uci -q del network.globals.ula_prefix" >> $CFG
echo "uci -q del network.wan6" >> $CFG
echo "uci -q add_list network.lan.dns='223.5.5.5'" >> $CFG
# PON
echo "uci -q set pon.line0.mode='xgpon'" >> $CFG
echo "uci -q set pon.line0_omci.loid='34550140977430000000'" >> $CFG
echo "" >> $CFG
echo "uci commit" >> $CFG

# repositories
echo "sed -i '/pon/d' /etc/apk/repositories.d/distfeeds.list" >> $CFG

# 添加 环境变量
sed -i "/TERM=xterm/d" etc/profile
sed -i "19aexport TERM=xterm" etc/profile

# 修改root密码
sed -i "/root/d" etc/shadow
echo 'root:$5$JuUAcy1OfW7hdOQz$/haSm.ZEJQJy9WCZZSYw8OgHCgDxR/kyL7oVtJKk7o6:20759:0:99999:7:::' >> etc/shadow

# authorized_keys
mkdir -p etc/dropbear
echo 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBCm/fzBKSSrwR8taYQURb/0p21tBpk6QCL9JviqUOvj zenith@linux' > etc/dropbear/authorized_keys

# 设置定时任务
# mkdir -p etc/crontabs
# echo '0 4 * * * ifdown wan && sleep 5 && ifup wan' > etc/crontabs/root

echo "🎉 diy.sh 执行完毕"
