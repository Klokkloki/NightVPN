# 🌐 Руководство по настройке реальных VPN серверов

## 📋 Обзор

Это руководство поможет вам настроить реальные VPN серверы для NightVPN. Мы рассмотрим настройку WireGuard, OpenVPN и IKEv2 серверов.

## 🔧 Требования

### Серверные требования:
- **VPS сервер** с Ubuntu 20.04+ или CentOS 8+
- **Минимум 1GB RAM** и 1 CPU core
- **Публичный IP адрес**
- **Root доступ** к серверу

### Рекомендуемые провайдеры VPS:
- **DigitalOcean** - от $5/месяц
- **Vultr** - от $2.50/месяц  
- **Linode** - от $5/месяц
- **AWS EC2** - от $3.50/месяц
- **Hetzner** - от €3.29/месяц

## 🛡️ WireGuard серверы

### 1. Установка WireGuard

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install wireguard

# CentOS/RHEL
sudo yum install epel-release
sudo yum install wireguard-tools
```

### 2. Генерация ключей

```bash
# Создание приватного ключа
wg genkey | tee privatekey | wg pubkey > publickey

# Создание конфигурации сервера
sudo nano /etc/wireguard/wg0.conf
```

### 3. Конфигурация сервера WireGuard

```ini
[Interface]
PrivateKey = YOUR_SERVER_PRIVATE_KEY
Address = 10.0.0.1/24
ListenPort = 51820
PostUp = iptables -A FORWARD -i %i -j ACCEPT; iptables -A FORWARD -o %i -j ACCEPT; iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE
PostDown = iptables -D FORWARD -i %i -j ACCEPT; iptables -D FORWARD -o %i -j ACCEPT; iptables -t nat -D POSTROUTING -o eth0 -j MASQUERADE

[Peer]
PublicKey = CLIENT_PUBLIC_KEY
AllowedIPs = 10.0.0.2/32
```

### 4. Запуск WireGuard

```bash
sudo systemctl enable wg-quick@wg0
sudo systemctl start wg-quick@wg0
```

## 🔐 OpenVPN серверы

### 1. Установка OpenVPN

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install openvpn easy-rsa

# CentOS/RHEL
sudo yum install openvpn easy-rsa
```

### 2. Настройка PKI

```bash
make-cadir ~/openvpn-ca
cd ~/openvpn-ca
source vars
./clean-all
./build-ca
./build-key-server server
./build-dh
openvpn --genkey --secret keys/ta.key
```

### 3. Конфигурация сервера OpenVPN

```bash
sudo nano /etc/openvpn/server.conf
```

```conf
port 1194
proto udp
dev tun
ca ca.crt
cert server.crt
key server.key
dh dh2048.pem
server 10.8.0.0 255.255.255.0
ifconfig-pool-persist ipp.txt
push "redirect-gateway def1 bypass-dhcp"
push "dhcp-option DNS 1.1.1.1"
push "dhcp-option DNS 1.0.0.1"
keepalive 10 120
cipher AES-256-GCM
auth SHA256
user nobody
group nogroup
persist-key
persist-tun
status openvpn-status.log
verb 3
explicit-exit-notify 1
```

### 4. Запуск OpenVPN

```bash
sudo systemctl enable openvpn@server
sudo systemctl start openvpn@server
```

## 🔑 IKEv2 серверы

### 1. Установка StrongSwan

```bash
# Ubuntu/Debian
sudo apt install strongswan strongswan-pki

# CentOS/RHEL
sudo yum install strongswan
```

### 2. Генерация сертификатов

```bash
ipsec pki --gen --type rsa --size 4096 --outform pem > server-key.pem
ipsec pki --self --ca --lifetime 3652 --in server-key.pem --dn "C=US, O=NightVPN, CN=NightVPN CA" --outform pem > ca-cert.pem
ipsec pki --gen --type rsa --size 4096 --outform pem > client-key.pem
ipsec pki --cert --type pkcs12 --in client-key.pem --nkn client --outform pem > client.p12
```

### 3. Конфигурация IKEv2

```bash
sudo nano /etc/ipsec.conf
```

```conf
config setup
    charondebug="ike 1, knl 1, cfg 0"
    uniqueids=no

conn ikev2-vpn
    auto=add
    compress=no
    type=tunnel
    keyexchange=ikev2
    fragmentation=yes
    forceencaps=yes
    dpdaction=clear
    dpddelay=300s
    dpdtimeout=300s
    ike=aes256-sha1-modp1024!
    esp=aes256-sha1!
    left=%any
    leftid=@server_domain_or_ip
    leftcert=server-cert.pem
    leftsendcert=always
    leftsubnet=0.0.0.0/0
    right=%any
    rightid=%any
    rightauth=eap-mschapv2
    rightsourceip=10.10.10.0/24
    rightdns=1.1.1.1,1.0.0.1
    rightsendcert=never
    eap_identity=%identity
```

## 🌍 Настройка серверов в разных странах

### Рекомендуемые локации:

1. **США (Нью-Йорк)**
   - DigitalOcean NYC1
   - Vultr New York
   - AWS us-east-1

2. **Великобритания (Лондон)**
   - DigitalOcean LON1
   - Vultr London
   - AWS eu-west-2

3. **Германия (Франкфурт)**
   - DigitalOcean FRA1
   - Vultr Frankfurt
   - AWS eu-central-1

4. **Нидерланды (Амстердам)**
   - DigitalOcean AMS3
   - Vultr Amsterdam
   - AWS eu-west-3

5. **Сингапур**
   - DigitalOcean SGP1
   - Vultr Singapore
   - AWS ap-southeast-1

## 🔒 Безопасность серверов

### 1. Настройка файрвола

```bash
# UFW (Ubuntu)
sudo ufw allow ssh
sudo ufw allow 51820/udp  # WireGuard
sudo ufw allow 1194/udp   # OpenVPN
sudo ufw allow 500/udp    # IKEv2
sudo ufw allow 4500/udp   # IKEv2 NAT-T
sudo ufw enable

# iptables
sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT
sudo iptables -A INPUT -p udp --dport 51820 -j ACCEPT
sudo iptables -A INPUT -p udp --dport 1194 -j ACCEPT
sudo iptables -A INPUT -p udp --dport 500 -j ACCEPT
sudo iptables -A INPUT -p udp --dport 4500 -j ACCEPT
```

### 2. Отключение IPv6 (опционально)

```bash
echo 'net.ipv6.conf.all.disable_ipv6 = 1' >> /etc/sysctl.conf
echo 'net.ipv6.conf.default.disable_ipv6 = 1' >> /etc/sysctl.conf
sysctl -p
```

### 3. Настройка fail2ban

```bash
sudo apt install fail2ban
sudo systemctl enable fail2ban
sudo systemctl start fail2ban
```

## 📊 Мониторинг серверов

### 1. Установка мониторинга

```bash
# Prometheus + Grafana
sudo apt install prometheus grafana
sudo systemctl enable prometheus grafana-server
sudo systemctl start prometheus grafana-server
```

### 2. Мониторинг VPN соединений

```bash
# WireGuard
wg show

# OpenVPN
cat /var/log/openvpn/openvpn-status.log

# IKEv2
ipsec status
```

## 🚀 Обфускация для обхода блокировок

### 1. WireGuard через Cloudflare

```bash
# Установка cloudflared
wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb
sudo dpkg -i cloudflared-linux-amd64.deb

# Настройка туннеля
cloudflared tunnel create nightvpn
cloudflared tunnel route dns nightvpn vpn.yourdomain.com
```

### 2. OpenVPN через Stunnel

```bash
sudo apt install stunnel4
sudo nano /etc/stunnel/stunnel.conf
```

```conf
[openvpn]
accept = 443
connect = 127.0.0.1:1194
cert = /etc/ssl/certs/stunnel.pem
key = /etc/ssl/private/stunnel.key
```

### 3. Shadowsocks для обфускации

```bash
pip install shadowsocks
sudo nano /etc/shadowsocks.json
```

```json
{
    "server": "0.0.0.0",
    "server_port": 8388,
    "local_address": "127.0.0.1",
    "local_port": 1080,
    "password": "your_password",
    "timeout": 300,
    "method": "aes-256-gcm"
}
```

## 📱 Интеграция с приложением

### 1. Обновление ServerService

Замените mock серверы в `RealServerService` на ваши реальные серверы:

```dart
VpnServer(
  id: 'wg-us-1',
  name: 'United States #1 (WireGuard)',
  country: 'United States',
  countryCode: 'US',
  city: 'New York',
  host: 'your-server-ip-or-domain.com',
  port: 51820,
  protocol: 'WireGuard',
  ping: 45,
  load: 23.5,
  isPremium: false,
  flagEmoji: '🇺🇸',
  latitude: 40.7128,
  longitude: -74.0060,
  isRecommended: true,
  config: 'YOUR_REAL_WIREGUARD_CONFIG',
),
```

### 2. Настройка API

Создайте API для управления серверами:

```dart
// API endpoints
const String API_BASE_URL = 'https://api.yourdomain.com';
const String SERVERS_ENDPOINT = '/api/v1/servers';
const String CONFIG_ENDPOINT = '/api/v1/config';
const String CREDENTIALS_ENDPOINT = '/api/v1/credentials';
```

### 3. Аутентификация пользователей

```dart
class AuthService {
  Future<String> login(String username, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'username': username,
      'password': password,
    });
    return response.data['token'];
  }
  
  Future<List<VpnServer>> getServers(String token) async {
    final response = await _dio.get('/servers', 
      options: Options(headers: {'Authorization': 'Bearer $token'}));
    return (response.data as List).map((json) => VpnServer.fromJson(json)).toList();
  }
}
```

## 🔧 Автоматизация развертывания

### 1. Ansible playbook

```yaml
---
- hosts: vpn_servers
  become: yes
  tasks:
    - name: Install WireGuard
      apt:
        name: wireguard
        state: present
    
    - name: Generate WireGuard keys
      shell: |
        wg genkey | tee /etc/wireguard/privatekey | wg pubkey > /etc/wireguard/publickey
    
    - name: Configure WireGuard
      template:
        src: wg0.conf.j2
        dest: /etc/wireguard/wg0.conf
    
    - name: Start WireGuard
      systemd:
        name: wg-quick@wg0
        enabled: yes
        state: started
```

### 2. Docker контейнеры

```dockerfile
FROM ubuntu:20.04

RUN apt-get update && apt-get install -y wireguard

COPY wg0.conf /etc/wireguard/
COPY start.sh /start.sh

RUN chmod +x /start.sh

CMD ["/start.sh"]
```

## 📈 Масштабирование

### 1. Load Balancer

```nginx
upstream vpn_servers {
    server 10.0.1.10:51820;
    server 10.0.1.11:51820;
    server 10.0.1.12:51820;
}

server {
    listen 51820 udp;
    proxy_pass vpn_servers;
    proxy_timeout 1s;
    proxy_responses 1;
}
```

### 2. Автоматическое создание серверов

```python
import boto3

def create_vpn_server(region, instance_type='t3.micro'):
    ec2 = boto3.client('ec2', region_name=region)
    
    response = ec2.run_instances(
        ImageId='ami-0c02fb55956c7d4',
        MinCount=1,
        MaxCount=1,
        InstanceType=instance_type,
        SecurityGroupIds=['sg-12345678'],
        UserData=open('user_data.sh').read()
    )
    
    return response['Instances'][0]['InstanceId']
```

## 🆘 Устранение неполадок

### Частые проблемы:

1. **Сервер не отвечает**
   - Проверьте файрвол
   - Убедитесь, что порты открыты
   - Проверьте статус сервисов

2. **Медленное подключение**
   - Проверьте нагрузку сервера
   - Оптимизируйте конфигурацию
   - Рассмотрите обновление сервера

3. **Блокировка трафика**
   - Используйте обфускацию
   - Смените порты
   - Используйте CDN

## 📞 Поддержка

Для получения помощи:
- Создайте Issue в репозитории
- Обратитесь к документации провайдеров VPS
- Изучите логи серверов

---

**🌙 NightVPN - Ваша свобода в интернете!**
