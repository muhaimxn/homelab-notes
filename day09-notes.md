# Day 9 - SSH Hardening and fail2ban

- Generated ed25519 key pair on Windows, added public key to authorized_keys
- Tested key login before disabling passwords to avoid lockout
- Disabled PasswordAuthentication and root login in /etc/ssh/sshd_config.d/01-hardening.conf
- Validated config with sshd -t before restarting ssh
- Installed fail2ban and enabled the sshd jail (maxretry 3, bantime 10m)
