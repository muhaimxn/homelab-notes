# Day 22 - GLPI Ticketing System (1 Jan 2027)

## Objective
Set up a helpdesk ticketing system to practise incident logging and ITIL basics.

## Environment
- Ubuntu Server VM (PHP 8.5.4)
- Web server: Apache on port 8082 (nginx already uses port 80)
- Database: MariaDB

## Steps

### 1. Pre-checks
```bash
php --version
df -h /
sudo ss -tlnp | grep -E ':80 |:8082 '
```

### 2. Extend the root volume (LVM, no reboot)
```bash
sudo vgs
sudo lvextend -r -L +5G /dev/ubuntu-vg/ubuntu-lv
df -h /
```

### 3. Install packages
```bash
sudo apt update
sudo apt install -y apache2 mariadb-server php php-cli php-mbstring php-xml php-ldap php-intl php-gd php-mysql php-zip php-bcmath php-curl php-bz2 libapache2-mod-php wget curl
```

### 4. Create the database
A dedicated user with access to the GLPI database only (least privilege).
```bash
sudo mariadb -e "CREATE DATABASE glpidb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
sudo mariadb -e "CREATE USER 'glpiuser'@'localhost' IDENTIFIED BY '<password>';"
sudo mariadb -e "GRANT ALL PRIVILEGES ON glpidb.* TO 'glpiuser'@'localhost';"
sudo sh -c 'mariadb-tzinfo-to-sql /usr/share/zoneinfo | mariadb mysql'
```

### 5. Download GLPI
```bash
cd /tmp
VER=$(curl -sL https://api.github.com/repos/glpi-project/glpi/releases/latest | grep '"tag_name"' | cut -d '"' -f4)
wget https://github.com/glpi-project/glpi/releases/download/$VER/glpi-$VER.tgz
sudo tar -xzf glpi-$VER.tgz -C /var/www/
sudo chown -R www-data:www-data /var/www/glpi
```

### 6. Configure Apache
In `/etc/apache2/ports.conf`, comment out `Listen 80` and add `Listen 8082`.

`/etc/apache2/sites-available/glpi.conf`:
```apache
<VirtualHost *:8082>
    DocumentRoot /var/www/glpi/public
    <Directory /var/www/glpi/public>
        Require all granted
        RewriteEngine On
        RewriteCond %{HTTP:Authorization} ^(.+)$
        RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]
        RewriteCond %{REQUEST_FILENAME} !-f
        RewriteRule ^(.*)$ index.php [QSA,L]
    </Directory>
</VirtualHost>
```

```bash
sudo a2enmod rewrite
sudo a2ensite glpi
sudo apache2ctl configtest
sudo systemctl restart apache2
sudo ufw allow 8082/tcp
```

### 7. Web setup
- VirtualBox port forwarding: host 8082 to guest 8082
- Opened http://localhost:8082 and ran the installer
- Changed the default account passwords

### 8. Sample incident ticket
- Title: User cannot access shared folder IT-Docs
- Followup: user was not a member of IT-Helpdesk
- Solution: added user to the group, signed out and in again

## Troubleshooting

| Problem | Cause | Fix |
|---|---|---|
| Apache failed to start | Port 80 already used by nginx | Moved Apache to port 8082 |
| `Cannot define multiple Listeners` | `Listen 8082` was written twice in ports.conf | Deleted both lines and added one |

## What I learned
- Two web servers can run on one host if they use different ports
- `apache2ctl configtest` shows the exact line of a config error
- A ticket keeps a record of the problem, the checks and the solution
