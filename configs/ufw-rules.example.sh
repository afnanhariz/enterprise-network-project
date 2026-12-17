#!/usr/bin/env bashExample UFW baseline rules for the Enterprise Network Firewall/Gateway VMReplace CLOUD_IP and SERVER_IP with your actual lab VM addresses.CLOUD_IP="192.168.123.107"
SERVER_IP="192.168.123.122"sudo ufw default deny incoming
sudo ufw default allow outgoingAllow management & web accesssudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcpBlock unwanted streaming/media traffic to Private Cloudsudo ufw deny in to "${CLOUD_IP}" port 1935 proto tcp   # RTMP
sudo ufw deny in to "${CLOUD_IP}" port 3478 proto udp   # WebRTC
sudo ufw deny in to "${CLOUD_IP}" port 5349 proto tcp   # STUN/TURN
sudo ufw deny in to "${CLOUD_IP}" port 4070 proto tcp   # SpotifyOptional: deny direct traffic from Linux server to cloud IPsudo ufw deny from "${SERVER_IP}" to "${CLOUD_IP}"sudo ufw enable
sudo ufw status numbered
