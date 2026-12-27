# Arsitektur Server

## Topologi

Windows Host (192.168.61.1/24) terhubung ke VM Ubuntu Server melalui jaringan VirtualBox Host-Only 192.168.61.0/24. VM memiliki alamat 192.168.61.65/24 dan hostname srv-nabila16165.

## Layanan

| Layanan | Port | Fungsi |
|---|---|---|
| OpenSSH | 22 | Administrasi dari host, hanya dengan key |
| BIND9 | 53 | DNS internal nabila16165.local |
| Apache2 + PHP 8.3 | 80 | Tiga virtual host: aplikasi UTS, Panel Admin, Roundcube |
| MariaDB | 3306 (loopback) | Database db_nabila16165 dan roundcube |
| vsftpd | 21, 40000-40100 | Transfer berkas aplikasi, chroot ke direktori aplikasi |
| Postfix | 25 | SMTP internal |
| Dovecot | 143 | IMAP dan penyimpanan Maildir |
| Roundcube | 80 | Webmail pada mail.nabila16165.local |
| UFW | - | Firewall host, default deny incoming |
| fail2ban | - | Perlindungan login SSH dan FTP |
| cron | - | Backup database harian pukul 02.00 |

## Alur Layanan

1. Host melakukan resolve DNS ke BIND9 pada VM.
2. Request HTTP diarahkan Apache berdasarkan header Host ke virtual host yang sesuai.
3. Panel Admin membaca tabel penjualan_obat dari database aplikasi.
4. Roundcube mengakses Dovecot melalui IMAP dan Postfix melalui SMTP lokal.
5. Backup harian dijalankan cron dengan kredensial pada /root/.my.cnf dan disimpan di /home/nabila/backup.

## Hardening

- Password SSH dinonaktifkan, login hanya menggunakan key ed25519.
- UFW hanya membuka port layanan yang dipakai.
- fail2ban mengaktifkan jail sshd dan vsftpd.
- Backup menggunakan retensi 7 hari.
