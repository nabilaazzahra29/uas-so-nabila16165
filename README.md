# UAS Sistem Operasi — Nabila Nur Azzahrani (A11.2025.16165)

Runbook dan arsip konfigurasi server hasil UTS + UAS. Seluruh kredensial pada repositori ini disamarkan dengan `***REDACTED***`.

## Ringkasan Infrastruktur

| Item | Nilai |
|---|---|
| Sistem operasi | Ubuntu Server 24.04.5 LTS |
| VM | srv-nabila16165 |
| IP Host-Only | 192.168.61.65/24 |
| Domain | nabila16165.local |
| Aplikasi UTS | Penjualan Obat Klinik (PHP + MariaDB) |
| Database | db_nabila16165 (tabel: penjualan_obat) |
| Subdomain | admin.nabila16165.local, mail.nabila16165.local |
| FTP | vsftpd 3.0.5, user ftpnabila, chroot /var/www/nabila16165.local |
| Mail | Postfix 3.8.6 + Dovecot 2.3.21 + Roundcube 1.6.6 |
| Akun email | admin@nabila16165.local, staff@nabila16165.local |
| Firewall | UFW: 22, 53, 80, 21, 40000:40100, 25, 143 |
| Hardening | SSH key-only, fail2ban (sshd + vsftpd), backup database harian pukul 02.00 |

## Layanan dan Port

| Port | Layanan |
|---|---|
| 22/tcp | SSH (key-only) |
| 53/tcp+udp | BIND9 |
| 80/tcp | Apache (3 virtual host) |
| 21/tcp + 40000-40100/tcp | vsftpd |
| 25/tcp | Postfix |
| 143/tcp | Dovecot IMAP |

## Struktur Repo

- `configs/` — konfigurasi Apache, BIND, Postfix, Dovecot, vsftpd, fail2ban, UFW, SSH, dan cron
- `scripts/` — skrip backup database
- `sql/` — skema tabel `penjualan_obat` tanpa data
- `docs/` — indeks bukti dan runbook demo

## Cara Restore Backup

    zcat /home/nabila/backup/db_nabila16165_YYYYMMDD_HHMMSS.sql.gz | sudo mysql --no-defaults db_nabila16165

Opsi `--no-defaults` dipakai agar perintah admin tidak membaca `/root/.my.cnf`.

## Catatan Redaksi

Password database, password mail, password Roundcube, private key SSH, `.my.cnf`, `config.php`, dan hash password panel tidak disertakan di repositori ini. Nilai yang diperlukan untuk dokumentasi ditulis sebagai `***REDACTED***`.

## Layanan Internal

- Aplikasi UTS: http://nabila16165.local
- Panel Admin: http://admin.nabila16165.local
- Webmail: http://mail.nabila16165.local

Repository ini hanya diakses dari jaringan Host-Only untuk keperluan praktikum.
