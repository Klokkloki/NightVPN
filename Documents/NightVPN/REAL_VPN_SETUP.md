# Настройка реальных VPN серверов для NightVPN

## 🚀 Что мы реализовали

✅ **Реальный VPN для Android** с нативным кодом  
✅ **Platform Channel** для связи Flutter ↔ Android  
✅ **VPN Service** с уведомлениями  
✅ **Разрешения** для VPN в AndroidManifest.xml  
✅ **Интеграция** с Flutter UI  

## 📋 Что нужно для работы

### 1. VPN Серверы
Вам нужны **реальные VPN серверы** в разных странах:

**Рекомендуемые провайдеры:**
- **DigitalOcean** (VPS) - $5/месяц
- **Vultr** - $3.50/месяц  
- **Linode** - $5/месяц
- **AWS EC2** - по использованию

**Страны для серверов:**
- 🇺🇸 **США** (Нью-Йорк, Лос-Анджелес)
- 🇩🇪 **Германия** (Франкфурт)
- 🇳🇱 **Нидерланды** (Амстердам)
- 🇸🇬 **Сингапур** (для Азии)
- 🇯🇵 **Япония** (Токио)

### 2. Настройка сервера (Ubuntu 20.04+)

#### Установка WireGuard (рекомендуется)
```bash
# Обновить систему
sudo apt update && sudo apt upgrade -y

# Установить WireGuard
sudo apt install wireguard -y

# Сгенерировать ключи
cd /etc/wireguard
sudo wg genkey | sudo tee privatekey | sudo wg pubkey > publickey

# Создать конфигурацию сервера
sudo nano /etc/wireguard/wg0.conf
```

#### Конфигурация WireGuard сервера
```ini
[Interface]
PrivateKey = <SERVER_PRIVATE_KEY>
Address = 10.0.0.1/24
ListenPort = 51820
PostUp = iptables -A FORWARD -i %i -j ACCEPT; iptables -A FORWARD -o %i -j ACCEPT; iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE
PostDown = iptables -D FORWARD -i %i -j ACCEPT; iptables -D FORWARD -o %i -j ACCEPT; iptables -t nat -D POSTROUTING -o eth0 -j MASQUERADE

[Peer]
PublicKey = <CLIENT_PUBLIC_KEY>
AllowedIPs = 10.0.0.2/32
```

#### Запуск WireGuard
```bash
# Включить IP forwarding
echo 'net.ipv4.ip_forward = 1' | sudo tee -a /etc/sysctl.conf
sudo sysctl -p

# Запустить WireGuard
sudo systemctl enable wg-quick@wg0
sudo systemctl start wg-quick@wg0

# Проверить статус
sudo wg show
```

### 3. Настройка OpenVPN (альтернатива)

#### Установка OpenVPN
```bash
# Установить OpenVPN
sudo apt install openvpn easy-rsa -y

# Настроить CA
make-cadir ~/openvpn-ca
cd ~/openvpn-ca
source vars
./clean-all
./build-ca
./build-key-server server
./build-dh
openvpn --genkey --secret keys/ta.key

# Создать конфигурацию
sudo cp ~/openvpn-ca/keys/{server.crt,server.key,ca.crt,dh2048.pem,ta.key} /etc/openvpn/
```

#### Конфигурация OpenVPN сервера
```bash
sudo nano /etc/openvpn/server.conf
```

```ini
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
push "dhcp-option DNS 8.8.8.8"
push "dhcp-option DNS 8.8.4.4"
keepalive 10 120
tls-auth ta.key 0
cipher AES-256-CBC
user nobody
group nogroup
persist-key
persist-tun
status openvpn-status.log
verb 3
```

### 4. Обновление конфигурации в приложении

#### В `lib/services/real_server_service.dart`:
```dart
_servers = [
  VpnServer(
    id: '1',
    name: 'USA - New York',
    country: 'USA',
    flag: 'assets/flags/us.svg',
    ipAddress: 'YOUR_SERVER_IP', // Замените на реальный IP
    ping: 25,
    protocol: 'WireGuard',
    config: '''
[Interface]
PrivateKey = <CLIENT_PRIVATE_KEY>
Address = 10.0.0.2/24
DNS = 8.8.8.8

[Peer]
PublicKey = <SERVER_PUBLIC_KEY>
Endpoint = YOUR_SERVER_IP:51820
AllowedIPs = 0.0.0.0/0
PersistentKeepalive = 25
''',
    city: 'New York',
    load: 30,
    flagEmoji: '🇺🇸',
  ),
  // Добавьте другие серверы...
];
```

### 5. Настройка Android приложения

#### В `android/app/src/main/java/com/example/nightvpn/VpnService.java`:
Обновите конфигурацию VPN:
```java
vpnInterface = builder
    .setSession("NightVPN")
    .addAddress("10.0.0.2", 32) // IP клиента
    .addDnsServer("8.8.8.8")
    .addDnsServer("8.8.4.4")
    .addRoute("0.0.0.0", 0) // Маршрутизировать весь трафик
    .establish();
```

### 6. Тестирование

#### Проверка сервера:
```bash
# Проверить статус WireGuard
sudo wg show

# Проверить логи
sudo journalctl -u wg-quick@wg0 -f

# Проверить подключения
sudo netstat -tulpn | grep :51820
```

#### Проверка в приложении:
1. Запустите приложение на Android устройстве
2. Выберите сервер
3. Нажмите "Connect"
4. Проверьте IP адрес: https://whatismyipaddress.com/

## 🔧 Дополнительные настройки

### Безопасность
```bash
# Настроить файрвол
sudo ufw allow 51820/udp  # WireGuard
sudo ufw allow 1194/udp   # OpenVPN
sudo ufw allow ssh
sudo ufw enable
```

### Мониторинг
```bash
# Установить htop для мониторинга
sudo apt install htop -y

# Мониторинг трафика
sudo apt install iftop -y
```

### Автоматическое обновление
```bash
# Настроить автообновления
sudo apt install unattended-upgrades -y
sudo dpkg-reconfigure unattended-upgrades
```

## 📱 Готовые конфигурации

### Для быстрого старта:
1. **Создайте VPS** на DigitalOcean ($5/месяц)
2. **Установите WireGuard** по инструкции выше
3. **Обновите IP адрес** в `real_server_service.dart`
4. **Соберите APK** и протестируйте

### Для продакшена:
1. **Несколько серверов** в разных странах
2. **Load balancer** для распределения нагрузки
3. **Мониторинг** серверов
4. **Автоматическое резервное копирование**

## 🚨 Важные моменты

- **Всегда используйте HTTPS** для API
- **Шифруйте конфигурации** серверов
- **Регулярно обновляйте** серверы
- **Мониторьте** использование трафика
- **Соблюдайте законы** страны размещения серверов

## 📞 Поддержка

Если нужна помощь с настройкой серверов - обращайтесь!  
Готов помочь с:
- Настройкой конкретного провайдера
- Конфигурацией WireGuard/OpenVPN
- Оптимизацией производительности
- Безопасностью серверов
