# Daftar Script dan Konfigurasi (`/src`) — Modul 5 (Soal 1–14)

Seluruh file di dalam folder ini disusun terpisah per nomor soal dengan format baris Unix (`LF`) agar dapat langsung dijalankan di container `debinet` GNS3.

| Folder | Soal | Isi / Target Node |
|---|---|---|
| `soal-01/` | VLSM & Pohon IP | Dokumentasi rujukan ke spreadsheet & gambar pohon IP |
| `soal-02/` | Topologi, IP Router & Forwarding | 17 file `/etc/network/interfaces` router, `enable_ip_forward.sh`, `dhcp_gendou.sh` |
| `soal-03/` | Static Routing & CIDR Summary | 17 skrip `/root/<nama>.sh` router + `temp_ip_hosts.sh` untuk 4 node uji |
| `soal-04/` | Source NAT & DNS | `gendo_nat.sh` (`MASQUERADE`) + `setup_dns.sh` |
| `soal-05/` | Firewall `Gendou` (`NAT1` Drop) | `gendo.sh` terpadu (Soal 2 + 3 + 4 + 5) |
| `soal-06/` | IP Statis Permanen 25 Host | 25 file `/etc/network/interfaces` host non-router |
| `soal-07/` | Layanan MAGI | `casper.sh`, `balthasar.sh`, `melchior.sh`, `test_lilith_to_magi.sh` |
| `soal-08/` | Layanan Normal `Pen-Pen` & `Tokyo3-Core` | `penpen.sh`, `tokyo3.sh`, `test_lilith_normal_and_port22.sh` |
| `soal-09/` | Sabotase Routing `Shigeru` | `diagnose_shigeru.sh`, `fix_shigeru.sh` |
| `soal-10/` | Sabotase NAT `Misato` & `Gendou` | `diagnose_nat.sh`, `fix_misato.sh`, `fix_gendou.sh` |
| `soal-11/` | Casper Jadi Hantu (Sebastian) | `casper.sh` (blokir `echo-request` masuk + TCP `5000`) |
| `soal-12/` | Perbaikan Firewall Casper (Sebastian) | `fix_casper_fw.sh` |
| `soal-13/` | Brankas Balthasar (Sebastian) | `balfirewall.sh` (chain `BALTHASAR-PORTS`) |
| `soal-14/` | Jam Kunjungan Pen-Pen (Sebastian) | `kunjung.sh` (chain `PENPEN-ALLOW`) |
