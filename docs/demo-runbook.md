# Runbook Demo UAS

Urutan demo 15-20 menit. Pengujian dilakukan dari komputer host, sedangkan administrasi dilakukan melalui SSH ke VM.

## Persiapan

- VM srv-nabila16165 menyala dan adapter Host-Only aktif.
- Tiga situs, FileZilla, dan webmail sudah bisa dibuka dari host.
- Siapkan terminal SSH dan satu terminal tambahan untuk uji login password.
- Akun lokal dipakai saat demo, tetapi tidak dituliskan di repositori.

## Urutan Demo

1. Pembuka: tampilkan hostname, alamat IP, status layanan, DNS, dan ketiga situs.
2. Panel Admin: login, tampilkan dashboard berisi 2 transaksi, 3 item, dan omzet Rp15.000.
3. FTP: connect dengan FileZilla, upload satu berkas, download kembali, lalu tampilkan berkas di server.
4. Mail: login admin, kirim email ke staff, login staff, buka Inbox, lalu tunjukkan balasan.
5. Hardening: tampilkan ufw status, fail2ban status sshd, uji ban/unban IP 192.168.61.99, bukti password SSH ditolak, login key berhasil, crontab, dan berkas backup.
6. Reboot: tampilkan layanan aktif kembali setelah reboot.
7. Git: buka repo GitHub, tunjukkan struktur file, README, dan riwayat commit.

## Catatan

- Jangan menampilkan kata sandi atau isi berkas konfigurasi yang memuat kredensial saat demo.
- Gunakan screenshot cadangan jika ada kendala teknis.
