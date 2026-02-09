#!/bin/sh
set -eu

# OpenWRT provisioning script
# - Configures three LAN interfaces with static IPs
# - Enables DHCP on each LAN
# - Enables routing between LANs without NAT by default

LAN1_NET="10.10.10.0/24"
LAN2_NET="10.10.20.0/24"
LAN3_NET="10.10.30.0/24"

LAN1_IP="10.10.10.1"
LAN2_IP="10.10.20.1"
LAN3_IP="10.10.30.1"

# Map VirtualBox adapters -> OpenWRT interfaces
# Adapter order in Vagrantfile:
#   1) lan-ubuntu  -> eth0
#   2) lan-win10   -> eth1
#   3) lan-win2022 -> eth2

uci batch <<UCI
set network.lan1=interface
set network.lan1.ifname='eth0'
set network.lan1.proto='static'
set network.lan1.ipaddr='${LAN1_IP}'
set network.lan1.netmask='255.255.255.0'

set network.lan2=interface
set network.lan2.ifname='eth1'
set network.lan2.proto='static'
set network.lan2.ipaddr='${LAN2_IP}'
set network.lan2.netmask='255.255.255.0'

set network.lan3=interface
set network.lan3.ifname='eth2'
set network.lan3.proto='static'
set network.lan3.ipaddr='${LAN3_IP}'
set network.lan3.netmask='255.255.255.0'
UCI

uci batch <<UCI
set dhcp.lan1=dhcp
set dhcp.lan1.interface='lan1'
set dhcp.lan1.start='100'
set dhcp.lan1.limit='100'
set dhcp.lan1.leasetime='12h'

set dhcp.lan2=dhcp
set dhcp.lan2.interface='lan2'
set dhcp.lan2.start='100'
set dhcp.lan2.limit='100'
set dhcp.lan2.leasetime='12h'

set dhcp.lan3=dhcp
set dhcp.lan3.interface='lan3'
set dhcp.lan3.start='100'
set dhcp.lan3.limit='100'
set dhcp.lan3.leasetime='12h'
UCI

# Firewall: allow forwarding between all LANs
uci batch <<UCI
set firewall.lan=zone
set firewall.lan.name='lan'
set firewall.lan.network='lan1 lan2 lan3'
set firewall.lan.input='ACCEPT'
set firewall.lan.output='ACCEPT'
set firewall.lan.forward='ACCEPT'

# NAT is intentionally disabled.
# To enable NAT (masquerading), uncomment the following line:
# set firewall.lan.masq='1'
UCI

uci commit network
uci commit dhcp
uci commit firewall

/etc/init.d/network restart
/etc/init.d/dnsmasq restart
/etc/init.d/firewall restart
