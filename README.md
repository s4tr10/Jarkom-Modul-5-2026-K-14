# Jarkom-Modul-5-2026-K-14
| No | Nama Anggota | NRP |
|:---:|---|:---:|
| 1 | Muhammad Satrio Utomo | 5027251022 |
| 2 | Sebastian Elroi Hasian Panjaitan | 5027251040 |

---

## Pengerjaan

### Soal 1 - Satrio
> **Markas tanpa peta:** tengah malam alarm meraung, dan Ritsuko terdiam. Markas sebesar ini dibangun tanpa peta alamat. Gendo anti pemborosan, jadi tiap subnet memakai **prefix terkecil yang muat**. Bagi prefix IP kelompokmu dengan VLSM untuk **17 LAN dan 16 link antar-router**, urut dari kebutuhan terbesar. Tunjukkan **tabel** berisi network, prefix, gateway, broadcast, IP terpakai, dan sisa. Tunjukkan juga **gambar pohon IP**, dengan subnet jalur **Dummy-Plug ke Armisael** dilingkari. Di laporan, jelaskan hitungan satu subnet.

**Ringkasan Implementasi:**
Pembagian alamat IP jaringan **Geofront** menggunakan metode **VLSM (Variable Length Subnet Mask)** dari prefix kelompok **K-14 (`192.218.0.0/16`)**. Seluruh kebutuhan **17 segmen LAN** dan **16 link point-to-point antar-router** (total 33 subnet) dihitung secara berurutan dari ukuran prefix terbesar ke terkecil, dengan urutan *tie-break* berupa segmen LAN didahulukan sebelum link antar-router, lalu mengikuti urutan pada Tabel Host. Seluruh alokasi masuk ke dalam rentang `192.218.0.0` hingga `192.218.4.171` tanpa ada subnet yang saling tumpang tindih (*overlap*).

---

#### 1. Tabel Pembagian IP VLSM (17 LAN dan 16 Link Antar-Router)

> **Lampiran Spreadsheet:**
> - File repository: [Tabel_Pembagian_IP_VLSM.xlsx](./Tabel_Pembagian_IP_VLSM.xlsx)
> - Google Sheets (Viewer): [Spreadsheet VLSM K-14 (Google Drive)](https://docs.google.com/spreadsheets/d/1vT30GRoZ9kZdyKJ3MuII4cc2ROLIkw-q/edit?usp=sharing&ouid=115244799405066992871&rtpof=true&sd=true)

Aturan perhitungan setiap segmen:
- **Kebutuhan IP Usable LAN** = `Jumlah Host di Tabel + 1` (ditambah `1` IP untuk interface gateway di router).
- **Kebutuhan IP Usable Link Antar-Router** = `2` (dua ujung interface router, cukup memakai prefix `/30`).
- **Gateway / IP Router**: memakai IP *usable* pertama di tiap subnet (`Network + 1`). Pada link antar-router, router induk (*upstream*) mendapat `Network + 1` dan router anak (*downstream*) mendapat `Network + 2`.
- **IP Terpakai** = `Jumlah Host + 1 Gateway` (untuk LAN) atau `2` (untuk link `/30`), dan **Sisa** = `Total Usable (2^h - 2) - IP Terpakai`.

| No | Segmen / Link | Router / Ujung | Host Diminta | Total Usable Dibutuhkan | Network | Prefix | Gateway / IP Router | Broadcast | IP Terpakai | Sisa |
|:---:|---|---|:---:|:---:|---|:---:|---|---|:---:|:---:|
| 1 | **Switch-Quarters** | Rei | 500 | 501 | `192.218.0.0` | `/23` | `192.218.0.1` | `192.218.1.255` | 501 | 9 |
| 2 | **Switch-Comm** | Hikari | 200 | 201 | `192.218.2.0` | `/24` | `192.218.2.1` | `192.218.2.255` | 201 | 53 |
| 3 | **Switch-Hangar** | Yui | 100 | 101 | `192.218.3.0` | `/25` | `192.218.3.1` | `192.218.3.127` | 101 | 25 |
| 4 | **Switch-Bunker** | Kensuke | 55 | 56 | `192.218.3.128` | `/26` | `192.218.3.129` | `192.218.3.191` | 56 | 6 |
| 5 | **Switch-Medic** | Maya | 26 | 27 | `192.218.3.192` | `/27` | `192.218.3.193` | `192.218.3.223` | 27 | 3 |
| 6 | **Switch-Relay** | Kaworu | 25 | 26 | `192.218.3.224` | `/27` | `192.218.3.225` | `192.218.3.255` | 26 | 4 |
| 7 | **Switch-Garden** | Shinji | 14 | 15 | `192.218.4.0` | `/27` | `192.218.4.1` | `192.218.4.31` | 15 | 15 |
| 8 | **Switch-Dock** | Mari | 12 | 13 | `192.218.4.32` | `/28` | `192.218.4.33` | `192.218.4.47` | 13 | 1 |
| 9 | **Switch-Lab** | Ritsuko | 5 | 6 | `192.218.4.48` | `/29` | `192.218.4.49` | `192.218.4.55` | 6 | 0 |
| 10 | **Switch-Terminal** | Fuyutsuki | 3 | 4 | `192.218.4.56` | `/29` | `192.218.4.57` | `192.218.4.63` | 4 | 2 |
| 11 | **Switch-Cage** | Misato | 3 | 4 | `192.218.4.64` | `/29` | `192.218.4.65` | `192.218.4.71` | 4 | 2 |
| 12 | **Switch-Dogma** | Toji | 2 | 3 | `192.218.4.72` | `/29` | `192.218.4.73` | `192.218.4.79` | 3 | 3 |
| 13 | **Switch-Monolith** | Shigeru | 2 | 3 | `192.218.4.80` | `/29` | `192.218.4.81` | `192.218.4.87` | 3 | 3 |
| 14 | **Switch-Radar** | Makoto | 4 | 5 | `192.218.4.88` | `/29` | `192.218.4.89` | `192.218.4.95` | 5 | 1 |
| 15 | **Switch-Archive** | Asuka | 1 | 2 | `192.218.4.96` | `/30` | `192.218.4.97` | `192.218.4.99` | 2 | 0 |
| 16 | **Switch-Intel** | Kaji | 1 | 2 | `192.218.4.100` | `/30` | `192.218.4.101` | `192.218.4.103` | 2 | 0 |
| 17 | **Switch-Cmd** | Gendou | 1 | 2 | `192.218.4.104` | `/30` | `192.218.4.105` | `192.218.4.107` | 2 | 0 |
| 18 | **Link Gendou - Yui** | Gendou ↔ Yui | - | 2 | `192.218.4.108` | `/30` | `192.218.4.109` / `192.218.4.110` | `192.218.4.111` | 2 | 0 |
| 19 | **Link Gendou - Hikari** | Gendou ↔ Hikari | - | 2 | `192.218.4.112` | `/30` | `192.218.4.113` / `192.218.4.114` | `192.218.4.115` | 2 | 0 |
| 20 | **Link Gendou - Asuka** | Gendou ↔ Asuka | - | 2 | `192.218.4.116` | `/30` | `192.218.4.117` / `192.218.4.118` | `192.218.4.119` | 2 | 0 |
| 21 | **Link Gendou - Kaji** | Gendou ↔ Kaji | - | 2 | `192.218.4.120` | `/30` | `192.218.4.121` / `192.218.4.122` | `192.218.4.123` | 2 | 0 |
| 22 | **Link Gendou - Misato** | Gendou ↔ Misato | - | 2 | `192.218.4.124` | `/30` | `192.218.4.125` / `192.218.4.126` | `192.218.4.127` | 2 | 0 |
| 23 | **Link Gendou - Shigeru** | Gendou ↔ Shigeru | - | 2 | `192.218.4.128` | `/30` | `192.218.4.129` / `192.218.4.130` | `192.218.4.131` | 2 | 0 |
| 24 | **Link Gendou - Fuyutsuki** | Gendou ↔ Fuyutsuki | - | 2 | `192.218.4.132` | `/30` | `192.218.4.133` / `192.218.4.134` | `192.218.4.135` | 2 | 0 |
| 25 | **Link Fuyutsuki - Maya** | Fuyutsuki ↔ Maya | - | 2 | `192.218.4.136` | `/30` | `192.218.4.137` / `192.218.4.138` | `192.218.4.139` | 2 | 0 |
| 26 | **Link Fuyutsuki - Toji** | Fuyutsuki ↔ Toji | - | 2 | `192.218.4.140` | `/30` | `192.218.4.141` / `192.218.4.142` | `192.218.4.143` | 2 | 0 |
| 27 | **Link Asuka - Kensuke** | Asuka ↔ Kensuke | - | 2 | `192.218.4.144` | `/30` | `192.218.4.145` / `192.218.4.146` | `192.218.4.147` | 2 | 0 |
| 28 | **Link Asuka - Ritsuko** | Asuka ↔ Ritsuko | - | 2 | `192.218.4.148` | `/30` | `192.218.4.149` / `192.218.4.150` | `192.218.4.151` | 2 | 0 |
| 29 | **Link Yui - Rei** | Yui ↔ Rei | - | 2 | `192.218.4.152` | `/30` | `192.218.4.153` / `192.218.4.154` | `192.218.4.155` | 2 | 0 |
| 30 | **Link Yui - Mari** | Yui ↔ Mari | - | 2 | `192.218.4.156` | `/30` | `192.218.4.157` / `192.218.4.158` | `192.218.4.159` | 2 | 0 |
| 31 | **Link Yui - Shinji** | Yui ↔ Shinji | - | 2 | `192.218.4.160` | `/30` | `192.218.4.161` / `192.218.4.162` | `192.218.4.163` | 2 | 0 |
| 32 | **Link Hikari - Kaworu** | Hikari ↔ Kaworu | - | 2 | `192.218.4.164` | `/30` | `192.218.4.165` / `192.218.4.166` | `192.218.4.167` | 2 | 0 |
| 33 | **Link Shigeru - Makoto** | Shigeru ↔ Makoto | - | 2 | `192.218.4.168` | `/30` | `192.218.4.169` / `192.218.4.170` | `192.218.4.171` | 2 | 0 |

*(Catatan: Pengurutan 16 link `/30` sengaja dikelompokkan per cabang parent di akhir agar blok cabang yang bersebelahan tetap rapi untuk keperluan ringkasan rute/CIDR pada tahap routing berikutnya.)*

---

#### 2. Pemetaan Alamat IP Host per Switch

Sesuai aturan di glosarium, IP usable pertama dipakai sebagai gateway router, lalu node container di bawah setiap switch diberi IP usable berikutnya secara berurutan sesuai daftar pada Tabel Host:

- **Switch-Quarters (`192.218.0.0/23`, GW `192.218.0.1`):** `Quarters` = `192.218.0.2/23`
- **Switch-Comm (`192.218.2.0/24`, GW `192.218.2.1`):** `Comm-Net` = `192.218.2.2/24`
- **Switch-Hangar (`192.218.3.0/25`, GW `192.218.3.1`):** `Hangar-Crew` = `192.218.3.2/25`
- **Switch-Bunker (`192.218.3.128/26`, GW `192.218.3.129`):** `Sachiel` = `192.218.3.130/26`
- **Switch-Medic (`192.218.3.192/27`, GW `192.218.3.193`):** `Pen-Pen` = `192.218.3.194/27`, `Medic-Bay` = `192.218.3.195/27`
- **Switch-Relay (`192.218.3.224/27`, GW `192.218.3.225`):** `Relay-Node` = `192.218.3.226/27`
- **Switch-Garden (`192.218.4.0/27`, GW `192.218.4.1`):** `Garden-Staff` = `192.218.4.2/27`
- **Switch-Dock (`192.218.4.32/28`, GW `192.218.4.33`):** `Dock-Crew` = `192.218.4.34/28`
- **Switch-Lab (`192.218.4.48/29`, GW `192.218.4.49`):** `Entry-Plug` = `192.218.4.50/29`, `Dummy-Plug` = `192.218.4.51/29`
- **Switch-Terminal (`192.218.4.56/29`, GW `192.218.4.57`):** `Magi-Casper` = `192.218.4.58/29`, `Magi-Balthasar` = `192.218.4.59/29`, `Magi-Melchior` = `192.218.4.60/29`
- **Switch-Cage (`192.218.4.64/29`, GW `192.218.4.65`):** `Unit-01` = `192.218.4.66/29`, `Unit-02` = `192.218.4.67/29`, `Unit-00` = `192.218.4.68/29`
- **Switch-Dogma (`192.218.4.72/29`, GW `192.218.4.73`):** `Lilith` = `192.218.4.74/29`, `Adam` = `192.218.4.75/29`
- **Switch-Monolith (`192.218.4.80/29`, GW `192.218.4.81`):** `Zeruel` = `192.218.4.82/29`, `Armisael` = `192.218.4.83/29`
- **Switch-Radar (`192.218.4.88/29`, GW `192.218.4.89`):** `Radar-Array` = `192.218.4.90/29`
- **Switch-Archive (`192.218.4.96/30`, GW `192.218.4.97`):** `Archive-Vault` = `192.218.4.98/30`
- **Switch-Intel (`192.218.4.100/30`, GW `192.218.4.101`):** `Spy` = `192.218.4.102/30`
- **Switch-Cmd (`192.218.4.104/30`, GW `192.218.4.105`):** `Tokyo3-Core` = `192.218.4.106/30`

---

#### 3. Penjelasan Perhitungan Satu Subnet (Contoh: `Switch-Garden`)

Sebagai contoh perhitungan, diambil segmen **Switch-Garden** (nomor 7) dengan kebutuhan **14 host** (`Garden-Staff = 14`) di bawah router **Shinji**:

1. **Hitung total IP *usable* yang dibutuhkan:**
   `Total Usable = 14 (host) + 1 (gateway Shinji) = 15 alamat`
2. **Tentukan jumlah bit host (`h`) dan prefix terkecil yang muat:**
   - Rumus alamat *usable* adalah `2^h - 2`.
   - Jika memakai `/28` (`h = 4`), maka `2^4 - 2 = 14` alamat *usable*. Jumlah ini **tidak cukup** karena masih kurang 1 alamat untuk gateway (butuh 15).
   - Maka harus memakai prefix `/27` (`h = 5`), karena `2^5 - 2 = 30 >= 15` alamat *usable*.
3. **Tentukan batas blok alamat (*block size*) dan alamat penting:**
   - Subnet sebelumnya (`Switch-Relay`) berakhir di broadcast `192.218.3.255`, sehingga alamat berikutnya adalah `192.218.4.0`.
   - Karena ukuran blok `/27` adalah `2^5 = 32` alamat dan `0` habis dibagi `32`, maka subnet ini valid dimulai di `192.218.4.0/27` (`netmask 255.255.255.224`).
   - **Network Address:** `192.218.4.0`
   - **Gateway (IP usable pertama):** `192.218.4.1` (dipasang pada interface router **Shinji**)
   - **IP Host (`Garden-Staff`):** `192.218.4.2`
   - **Broadcast Address:** `192.218.4.0 + 32 - 1 = 192.218.4.31`
   - **IP Terpakai & Sisa:** Terpakai = `14 + 1 = 15` IP, sehingga Sisa = `30 - 15 = 15` IP *usable*.

---

#### 4. Pohon Pembagian IP & Jalur `Dummy-Plug` ke `Armisael`

Berikut adalah visualisasi pohon pembagian biner VLSM dari prefix `192.218.0.0/16` (sub-blok `192.218.0.0/21` hingga `/30`):

![Pohon Pembagian IP VLSM](Screenshot/1.1-pohon-ip.png)

Berdasarkan topologi jaringan, paket yang dikirim dari **Dummy-Plug** (`192.218.4.51`) menuju **Armisael** (`192.218.4.83`) melewati rangkaian router `Ritsuko -> Asuka -> Gendou -> Shigeru`. Oleh karena itu, **5 subnet** yang dilewati dan dilingkari merah pada pohon IP adalah:
1. **`192.218.4.48/29`** — `Switch-Lab` (segmen asal **Dummy-Plug** ke gateway **Ritsuko**).
2. **`192.218.4.148/30`** — `Link Asuka - Ritsuko` (tautan antar-router dari **Ritsuko** ke **Asuka**).
3. **`192.218.4.116/30`** — `Link Gendou - Asuka` (tautan antar-router dari **Asuka** ke **Gendou**).
4. **`192.218.4.128/30`** — `Link Gendou - Shigeru` (tautan antar-router dari **Gendou** ke **Shigeru**).
5. **`192.218.4.80/29`** — `Switch-Monolith` (segmen tujuan **Armisael** dari gateway **Shigeru**).

---

### Soal 2 - Satrio
> **Geofront gelap gulita:** kabel sudah ditarik, tapi saat Misato menekan tombol daya, Geofront tetap gelap. Tidak ada alamat dan tidak ada rute. Pasang semua node di GNS3 sesuai topologi. Beri IP ke tiap interface router sesuai soal 1, lalu aktifkan IP forwarding di semua router. Hanya Gendo yang terhubung ke NAT1 dan mendapat alamat lewat DHCP. Router lain baru bisa memasang paket setelah soal 4, karena internet baru ada saat itu. Tunjukkan `ip -br` di tiap router dan ping dua ujung tiap link router ke router.

**Ringkasan Implementasi:**
Membangun topologi lengkap **Operation Geofront** (60 node: 1 `NAT1`, 17 router berbasis `ardhptr21/debinet:latest`, 17 Ethernet Switch, dan 25 host berbasis `ardhptr21/debinet:latest`) di GNS3 dengan standarisasi penomoran port kabel (`eth0` ke atas, `eth1` ke switch LAN lokal, `eth2+` ke router anak), menetapkan IP statis pada seluruh antarmuka internal ke-17 router sesuai tabel VLSM Soal 1 (serta `dhcp` pada `eth0` `Gendou`), dan mengaktifkan `net.ipv4.ip_forward=1` lewat skrip `/root/<nama>.sh` di setiap router.

---

#### 1. Pemasangan Topologi dan Standarisasi Port Router

Seluruh node dirangkai persis mengikuti topologi referensi dengan konvensi port yang seragam agar proses konfigurasi dan *troubleshooting* mudah dilacak:
- **`eth0`**: selalu menghadap *upstream* (`NAT1` di `Gendou`, atau router induk di 16 router lainnya).
- **`eth1`**: selalu menghadap ke *switch* LAN lokal masing-masing router.
- **`eth2` s.d. `eth8`**: menghadap ke router anak di bawahnya.

![Topologi GNS3 Geofront](Screenshot/2.1-topologi-gns3.jpg)

Pemetaan antarmuka pada ke-17 router:

| Router | `eth0` (Atas) | `eth1` (LAN Lokal) | `eth2` dst. (Link ke Router Anak) |
|---|---|---|---|
| **Gendou** | `NAT1` (DHCP) | `192.218.4.105/30` (`Switch-Cmd`) | `eth2` Yui (`.109`), `eth3` Hikari (`.113`), `eth4` Asuka (`.117`), `eth5` Kaji (`.121`), `eth6` Misato (`.125`), `eth7` Shigeru (`.129`), `eth8` Fuyutsuki (`.133`) |
| **Yui** | `192.218.4.110/30` (Gendou) | `192.218.3.1/25` (`Switch-Hangar`) | `eth2` Rei (`.153`), `eth3` Mari (`.157`), `eth4` Shinji (`.161`) |
| **Rei** | `192.218.4.154/30` (Yui) | `192.218.0.1/23` (`Switch-Quarters`) | - |
| **Mari** | `192.218.4.158/30` (Yui) | `192.218.4.33/28` (`Switch-Dock`) | - |
| **Shinji** | `192.218.4.162/30` (Yui) | `192.218.4.1/27` (`Switch-Garden`) | - |
| **Hikari** | `192.218.4.114/30` (Gendou) | `192.218.2.1/24` (`Switch-Comm`) | `eth2` Kaworu (`.165`) |
| **Kaworu** | `192.218.4.166/30` (Hikari) | `192.218.3.225/27` (`Switch-Relay`) | - |
| **Asuka** | `192.218.4.118/30` (Gendou) | `192.218.4.97/30` (`Switch-Archive`) | `eth2` Kensuke (`.145`), `eth3` Ritsuko (`.149`) |
| **Kensuke** | `192.218.4.146/30` (Asuka) | `192.218.3.129/26` (`Switch-Bunker`) | - |
| **Ritsuko** | `192.218.4.150/30` (Asuka) | `192.218.4.49/29` (`Switch-Lab`) | - |
| **Kaji** | `192.218.4.122/30` (Gendou) | `192.218.4.101/30` (`Switch-Intel`) | - |
| **Misato** | `192.218.4.126/30` (Gendou) | `192.218.4.65/29` (`Switch-Cage`) | - |
| **Shigeru** | `192.218.4.130/30` (Gendou) | `192.218.4.81/29` (`Switch-Monolith`) | `eth2` Makoto (`.169`) |
| **Makoto** | `192.218.4.170/30` (Shigeru) | `192.218.4.89/29` (`Switch-Radar`) | - |
| **Fuyutsuki** | `192.218.4.134/30` (Gendou) | `192.218.4.57/29` (`Switch-Terminal`) | `eth2` Maya (`.137`), `eth3` Toji (`.141`) |
| **Maya** | `192.218.4.138/30` (Fuyutsuki) | `192.218.3.193/27` (`Switch-Medic`) | - |
| **Toji** | `192.218.4.142/30` (Fuyutsuki) | `192.218.4.73/29` (`Switch-Dogma`) | - |

---

#### 2. Konfigurasi IP Interface dan IP Forwarding

Setiap router dikonfigurasi melalui `/etc/network/interfaces` di menu *Edit config* GNS3 agar IP tetap tersimpan saat node dijalankan ulang. Sebagai contoh representatif:

- **`Gendou` (`/etc/network/interfaces`):**
```text
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp

auto eth1
iface eth1 inet static
    address 192.218.4.105
    netmask 255.255.255.252
# (eth2 s.d. eth8 dipasang berurutan ke 7 router anak dengan netmask /30 = 255.255.255.252)
```

- **`Yui` (router cabang) & `Rei` (router ujung):**
```text
# Contoh Yui
auto eth0
iface eth0 inet static
    address 192.218.4.110
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.218.3.1
    netmask 255.255.255.128
# eth2 (Rei: 192.218.4.153/30), eth3 (Mari: 192.218.4.157/30), eth4 (Shinji: 192.218.4.161/30)
```

Untuk mengaktifkan fungsi *routing* agar paket bisa diteruskan lintas antarmuka, di seluruh router dibuat skrip inisialisasi `/root/<nama>.sh` (misalnya `/root/gendo.sh`, `/root/yui.sh`, dst.) berisi:
```bash
#!/bin/bash
sysctl -w net.ipv4.ip_forward=1
```

---

#### 3. Prosedur Pengujian dan Verifikasi

**A. Verifikasi Antarmuka (`ip -br a`) dan Status `ip_forward`**
Pengujian dilakukan menggunakan `ip -br a && sysctl net.ipv4.ip_forward` pada node sampel (`Gendou`, `Yui`, `Rei`, `Mari`, dan `Shinji`):
![Verifikasi ip -br a dan IP Forwarding](Screenshot/2.2-ip-br-routers.jpg)
- **Hasil Verifikasi:** Seluruh interface internal berstatus aktif (`UNKNOWN` pada container Docker GNS3 menandakan link `UP`), alamat IP dan prefix masing-masing sesuai dengan tabel VLSM Soal 1, serta `net.ipv4.ip_forward = 1` aktif.
- **Verifikasi DHCP `eth0` pada `Gendou`:** Setelah layanan DHCP `NAT1` di server GNS3 kembali normal, antarmuka `eth0` pada `Gendou` langsung memperoleh alamat DHCP `192.168.122.36/24` beserta `default via 192.168.122.1 dev eth0` dan berhasil melakukan `ping 8.8.8.8` (`0% packet loss`).
![Verifikasi DHCP eth0 dan Internet Gendou](Screenshot/2.6-gendou-dhcp.jpg)

**B. Verifikasi Konektivitas Dua Ujung Link Antar-Router**
Pengujian dilakukan secara dua arah (*upstream* ↔ *downstream*) pada link yang terhubung:
1. **Sampling dari `Gendou` menuju router anak (`.110`, `.114`, `.118`, `.122`, `.126`):**
   ![Ping dari Gendou ke Router Anak](Screenshot/2.3-ping-gendou.jpg)
2. **Sampling dari `Yui` menuju `Gendou` (`.109`) dan ketiga router anaknya (`Rei` `.154`, `Mari` `.158`, `Shinji` `.162`):**
   ![Ping dari Yui ke Gendou dan Anak](Screenshot/2.4-ping-yui.jpg)
3. **Sampling dari `Rei` balik menuju `Yui` (`.153`):**
   ![Ping dari Rei ke Yui](Screenshot/2.5-ping-rei.png)
- **Hasil Verifikasi:** Seluruh pengujian ping antar-ujung link menunjukkan **0% packet loss** dengan *latency* wajar antar-container (`0.2–1.4 ms`), membuktikan setiap kabel dan segmen `/30` berfungsi dua arah.

---

### Soal 3 - Satrio
> **Pulau-pulau yang terpisah:** lampu mulai menyala, tapi tiap segmen masih seperti pulau terpisah. Fuyutsuki mengingatkan: bangun jalur dari Gendo ke bawah, cabang demi cabang. Hubungkan semua subnet dengan routing statis dan jumlah rute sesedikit mungkin. Router selain Gendo cukup punya satu default route ke atas dan rute untuk subnet di bawahnya. Gendo memakai default route ke NAT1. Subnet satu cabang yang bisa digabung tepat menjadi satu CIDR harus diringkas. Untuk soal 3 sampai 5, beri IP dan gateway sementara pada node uji. IP permanen dibuat di soal 6. Buktikan Armisael bisa ping ke Lilith, Sachiel, dan Comm-Net.

**Ringkasan Implementasi:**
Menghubungkan seluruh segmen jaringan **Geofront** menggunakan *static routing* minimal dari `Gendou` ke bawah cabang demi cabang. Seluruh perintah rute dituliskan di skrip `/root/<nama>.sh` menggunakan `ip route replace` agar bersifat idempoten saat skrip dijalankan ulang. Ke-16 router di bawah `Gendou` hanya memiliki satu `default route` ke router induk dan rute ke subnet anak di bawahnya (11 router *leaf* hanya memerlukan satu `default route`), sedangkan pada `Gendou`, empat pasang subnet satu cabang yang memenuhi batas biner CIDR diringkas tepat dari **25 rute menjadi 21 rute**.

---

#### 1. Ringkasan CIDR (*Route Summarization*) pada `Gendou`

Agar jumlah rute pada `Gendou` sesedikit mungkin tanpa memasukkan IP di luar cabang yang dituju, pasangan subnet bersebelahan pada cabang yang sama digabungkan menjadi satu blok CIDR:

| Cabang Tujuan (Next-Hop) | Subnet Asal yang Digabung | Hasil Ringkasan CIDR |
|---|---|---|
| **Shigeru** (`192.218.4.130`) | `192.218.4.80/29` (`Switch-Monolith`) + `192.218.4.88/29` (`Switch-Radar`) | **`192.218.4.80/28`** |
| **Fuyutsuki** (`192.218.4.134`) | `192.218.4.136/30` (`Link Maya`) + `192.218.4.140/30` (`Link Toji`) | **`192.218.4.136/29`** |
| **Asuka** (`192.218.4.118`) | `192.218.4.144/30` (`Link Kensuke`) + `192.218.4.148/30` (`Link Ritsuko`) | **`192.218.4.144/29`** |
| **Yui** (`192.218.4.110`) | `192.218.4.152/30` (`Link Rei`) + `192.218.4.156/30` (`Link Mari`) | **`192.218.4.152/29`** |

---

#### 2. Konfigurasi Skrip Routing (`/root/<nama>.sh`) dan IP Uji Sementara

1. **Skrip Router Pusat `Gendou` (`/root/gendo.sh` — 21 rute statis):**
   ```bash
   #!/bin/bash
   sysctl -w net.ipv4.ip_forward=1

   # Cabang Yui (via 192.218.4.110) - 7 subnet diringkas menjadi 6 rute
   ip route replace 192.218.0.0/23 via 192.218.4.110
   ip route replace 192.218.3.0/25 via 192.218.4.110
   ip route replace 192.218.4.0/27 via 192.218.4.110
   ip route replace 192.218.4.32/28 via 192.218.4.110
   ip route replace 192.218.4.152/29 via 192.218.4.110
   ip route replace 192.218.4.160/30 via 192.218.4.110

   # Cabang Hikari (via 192.218.4.114)
   ip route replace 192.218.2.0/24 via 192.218.4.114
   ip route replace 192.218.3.224/27 via 192.218.4.114
   ip route replace 192.218.4.164/30 via 192.218.4.114

   # Cabang Asuka (via 192.218.4.118) - 5 subnet diringkas menjadi 4 rute
   ip route replace 192.218.3.128/26 via 192.218.4.118
   ip route replace 192.218.4.48/29 via 192.218.4.118
   ip route replace 192.218.4.96/30 via 192.218.4.118
   ip route replace 192.218.4.144/29 via 192.218.4.118

   # Cabang Kaji (via 192.218.4.122) & Misato (via 192.218.4.126)
   ip route replace 192.218.4.100/30 via 192.218.4.122
   ip route replace 192.218.4.64/29 via 192.218.4.126

   # Cabang Shigeru (via 192.218.4.130) - 3 subnet diringkas menjadi 2 rute
   ip route replace 192.218.4.80/28 via 192.218.4.130
   ip route replace 192.218.4.168/30 via 192.218.4.130

   # Cabang Fuyutsuki (via 192.218.4.134) - 5 subnet diringkas menjadi 4 rute
   ip route replace 192.218.3.192/27 via 192.218.4.134
   ip route replace 192.218.4.56/29 via 192.218.4.134
   ip route replace 192.218.4.72/29 via 192.218.4.134
   ip route replace 192.218.4.136/29 via 192.218.4.134
   ```
   *(Rute default pada `Gendou` menuju `NAT1` diterima otomatis lewat DHCP pada `eth0`.)*

2. **Router Cabang Tengah (contoh `Yui` di `/root/yui.sh`) & Router *Leaf*:**
   - **Router cabang tengah (`Yui`, `Hikari`, `Asuka`, `Shigeru`, `Fuyutsuki`):** berisi 1 `default route` ke `Gendou` ditambah rute LAN anak masing-masing:
     ```bash
     #!/bin/bash
     sysctl -w net.ipv4.ip_forward=1
     ip route replace default via 192.218.4.109
     ip route replace 192.218.0.0/23 via 192.218.4.154
     ip route replace 192.218.4.32/28 via 192.218.4.158
     ip route replace 192.218.4.0/27 via 192.218.4.162
     ```
   - **11 Router *leaf* (`Rei`, `Mari`, `Shinji`, `Kaworu`, `Kensuke`, `Ritsuko`, `Kaji`, `Misato`, `Makoto`, `Maya`, `Toji`):** cukup memakai 1 `default route` ke IP router induknya masing-masing (`ip route replace default via <IP_induk>`).

3. **Penetapan IP dan Gateway Sementara pada 4 Node Uji:**
   - **`Armisael`:** `ip addr replace 192.218.4.83/29 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.4.81`
   - **`Lilith`:** `ip addr replace 192.218.4.74/29 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.4.73`
   - **`Sachiel`:** `ip addr replace 192.218.3.130/26 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.3.129`
   - **`Comm-Net`:** `ip addr replace 192.218.2.2/24 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.2.1`

---

#### 3. Prosedur Pengujian dan Verifikasi

**A. Verifikasi Tabel Routing Minimal (`ip r`) pada `Gendou` dan Router Cabang (`Yui`)**
1. **Tabel routing `Gendou`:**
   ![Tabel Routing Gendou](Screenshot/3.1-route-gendou.jpg)
   Terlihat seluruh **21 rute statis** terpasang rapi bersama **4 blok CIDR ringkasan** (`192.218.4.80/28`, `192.218.4.136/29`, `192.218.4.144/29`, dan `192.218.4.152/29`).
2. **Tabel routing sampling router cabang (`Yui`):**
   ![Tabel Routing Yui](Screenshot/3.2-route-yui.jpg)
   `Yui` hanya menyimpan satu `default route` ke atas (`192.218.4.109` / `Gendou`) dan tiga rute subnet anak di bawahnya (`Rei`, `Mari`, dan `Shinji`).

**B. Verifikasi Konektivitas Lintas Cabang dari `Armisael`**
Pengujian dilakukan dari node **`Armisael`** (`192.218.4.83`) ke **`Lilith`** (`192.218.4.74`), **`Sachiel`** (`192.218.3.130`), dan **`Comm-Net`** (`192.218.2.2`):
![Ping dari Armisael ke Lilith, Sachiel, dan Comm-Net](Screenshot/3.3-ping-armisael.jpg)
- **Parameter yang Diverifikasi:** Ketiga tujuan menghasilkan **0% packet loss** dengan penurunan TTL yang sesuai jumlah hop router (`ttl=60` untuk 4 hop ke `Lilith` via `Shigeru → Gendou → Fuyutsuki → Toji` dan ke `Sachiel` via `Shigeru → Gendou → Asuka → Kensuke`; serta `ttl=61` untuk 3 hop ke `Comm-Net` via `Shigeru → Gendou → Hikari`).

---

### Soal 4 - Satrio
> **Haus kabar dari dunia luar:** Maya melapor bahwa semua sistem butuh update dari luar, padahal pintu keluarnya hanya Gendo. IP dari NAT1 juga bisa berganti kapan saja. Beri seluruh jaringan akses internet lewat Gendo. Konfigurasinya tidak boleh perlu diubah saat IP NAT1 berganti. Hanya traffic dari prefix internal yang keluar lewat NAT1 yang boleh diterjemahkan alamatnya, sedangkan traffic antar-LAN harus tetap membawa alamat asli pengirimnya. Node yang nanti memasang paket juga harus bisa me-resolve nama domain. Selesaikan sebelum node lain memasang paket. Buktikan ping `8.8.8.8` dan ping `deb.debian.org` dari Armisael dan Lilith berhasil, dan tunjukkan counter rule NAT.

**Ringkasan Implementasi:**
Menambahkan aturan Source NAT dinamis (`MASQUERADE`) pada router pusat `Gendou` di dalam `/root/gendo.sh` khusus untuk paket yang berasal dari prefix internal `192.218.0.0/16` dan keluar melalui antarmuka WAN `eth0` (`NAT1`), serta mengonfigurasi DNS resolver publik (`8.8.8.8` dan `1.1.1.1`) pada node uji agar mampu menerjemahkan nama domain eksternal seperti `deb.debian.org`.

---

#### 1. Konfigurasi Source NAT (`MASQUERADE`) pada `Gendou`

Aturan NAT dirancang agar memenuhi dua syarat utama:
1. **Adaptif terhadap perubahan IP `NAT1`:** Memakai target **`MASQUERADE`** alih-alih `SNAT --to-source`, karena `MASQUERADE` otomatis memakai alamat IP aktif pada interface `eth0` setiap kali IP DHCP berganti.
2. **Hanya menerjemahkan traffic internet dari internal:** Memberi filter **`-s 192.218.0.0/16 -o eth0`**, sehingga paket keluar menuju internet lewat `NAT1` diterjemahkan alamat sumbernya, sedangkan lalu lintas antar-LAN (keluar lewat `eth1`–`eth8`) tidak tersentuh NAT dan tetap membawa IP asli pengirim.

Penambahan konfigurasi pada `/root/gendo.sh`:
```bash
# Soal 4: Source NAT (MASQUERADE) hanya untuk prefix internal keluar lewat NAT1 (eth0)
iptables -t nat -F POSTROUTING
iptables -t nat -A POSTROUTING -s 192.218.0.0/16 -o eth0 -j MASQUERADE
```

---

#### 2. Konfigurasi DNS Resolver pada Node Uji

Supaya node internal bisa me-resolve domain publik meskipun IP `NAT1` berubah, `/etc/resolv.conf` pada `Armisael` dan `Lilith` diisi resolver publik:
```bash
printf "nameserver 8.8.8.8\nnameserver 1.1.1.1\n" > /etc/resolv.conf
```

---

#### 3. Prosedur Pengujian dan Verifikasi

**A. Verifikasi Ping IP Publik (`8.8.8.8`) dan Domain (`deb.debian.org`) dari `Armisael` dan `Lilith`**
![Ping 8.8.8.8 dan deb.debian.org dari Armisael dan Lilith](Screenshot/4.2-ping-internet.jpg)
- **Parameter yang Diverifikasi:** Kedua node (`Armisael` dan `Lilith`) berhasil melakukan `ping` ke `8.8.8.8` (`0% packet loss`, *latency* `~22 ms`) sekaligus me-resolve dan mem-ping `deb.debian.org` (`debian.map.fastlydns.net`) dengan `0% packet loss`.

**B. Verifikasi Counter Rule NAT pada `Gendou`**
Jalankan `iptables -t nat -L POSTROUTING -v -n` di `Gendou`:
![Counter Rule NAT POSTROUTING di Gendou](Screenshot/4.1-nat-counter-gendou.png)
- **Parameter yang Diverifikasi:** Rule `MASQUERADE` dengan kondisi `-s 192.218.0.0/16` dan `-o eth0` aktif serta mencatat pertambahan *counter* (`8 pkts, 604 bytes`), membuktikan seluruh paket keluar dari jaringan internal ke internet berhasil ditranslasikan oleh `Gendou`.

---

### Soal 5 - Satrio
> **Pintu depan dikunci rapat:** Kaji memperingatkan Kaworu bahwa SEELE cukup mengetuk pintu depan. Gendo mengunci NAT1: **boleh keluar, tidak boleh dimasuki**. Di Gendo, ubah policy INPUT dan FORWARD menjadi DROP. Lalu izinkan empat hal: (a) balasan koneksi yang sudah ada, (b) traffic dari jaringan internal ke internet, (c) traffic antar-LAN, dan (d) traffic dari jaringan internal ke Gendo sendiri. **Loopback dan DHCP dari NAT1** juga harus tetap jalan. Koneksi baru dari sisi NAT1 tidak boleh masuk. Soal 2 sampai 4 harus tetap jalan, dan semuanya ditulis di `gendo.sh`. Tunjukkan `iptables -S` di Gendo, dan buktikan ping `8.8.8.8` dari Armisael masih berhasil.

**Ringkasan Implementasi:**
Mengamankan gerbang utama `Gendou` agar koneksi baru dari sisi luar (`NAT1` / `eth0`) tidak dapat masuk ke router maupun jaringan internal dengan mengubah *default policy* rantai `INPUT` dan `FORWARD` menjadi `DROP` (`OUTPUT ACCEPT`), sekaligus tetap mengizinkan lalu lintas yang diwajibkan: *loopback*, DHCP dari `NAT1`, balasan koneksi yang sudah terbentuk (`ESTABLISHED,RELATED`), akses jaringan internal ke `Gendou`, akses internal ke internet, serta komunikasi antar-LAN. Seluruh aturan Soal 2 hingga Soal 5 digabungkan secara idempoten ke dalam `/root/gendo.sh`.

---

#### 1. Perancangan Aturan Firewall pada `/root/gendo.sh`

Agar penguncian `NAT1` berjalan tanpa memutus fungsi jaringan internal maupun *idempotency* saat skrip dijalankan ulang:
- **Reset awal:** `iptables -F`, `iptables -X`, dan `iptables -t nat -F POSTROUTING` dijalankan sebelum memasang ulang aturan agar rule tidak menumpuk.
- **Rantai `INPUT` (menuju `Gendou` sendiri):**
  - `-i lo -j ACCEPT`: menjaga lalu lintas *loopback* (`127.0.0.1`).
  - `-m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT`: mengizinkan balasan koneksi keluar yang dibuat `Gendou` sendiri.
  - `-i eth0 -p udp --sport 67 --dport 68 -j ACCEPT`: menjaga proses pembaruan alamat DHCP dari `NAT1`.
  - `! -i eth0 -s 192.218.0.0/16 -j ACCEPT`: mengizinkan akses dari subnet internal ke `Gendou`, sekaligus mencegah paket *spoofing* dari sisi `eth0`.
- **Rantai `FORWARD` (melintasi `Gendou`):**
  - `-m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT`: mengizinkan balasan koneksi baik dari internet maupun antar-LAN.
  - `! -i eth0 -o eth0 -s 192.218.0.0/16 -j ACCEPT`: mengizinkan lalu lintas keluar dari jaringan internal menuju internet via `NAT1`.
  - `! -i eth0 ! -o eth0 -s 192.218.0.0/16 -d 192.218.0.0/16 -j ACCEPT`: mengizinkan komunikasi antar-LAN tanpa melalui `eth0`.
- **Default Policy (`DROP`):** `iptables -P INPUT DROP` dan `iptables -P FORWARD DROP` menolak seluruh koneksi baru yang datang dari arah `NAT1` (`eth0`).

Potongan aturan firewall dan NAT di `/root/gendo.sh`:
```bash
# === Reset Rule Sebelum Pasang Ulang (Idempoten) ===
iptables -F
iptables -X
iptables -t nat -F POSTROUTING

# === Soal 4: Source NAT (Hanya Prefix Internal Keluar Lewat NAT1) ===
iptables -t nat -A POSTROUTING -s 192.218.0.0/16 -o eth0 -j MASQUERADE

# === Soal 5: Firewall Gendou (Kunci NAT1) ===
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
iptables -A INPUT ! -i eth0 -s 192.218.0.0/16 -j ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD ! -i eth0 -o eth0 -s 192.218.0.0/16 -j ACCEPT
iptables -A FORWARD ! -i eth0 ! -o eth0 -s 192.218.0.0/16 -d 192.218.0.0/16 -j ACCEPT

iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT
```

---

#### 2. Prosedur Pengujian dan Verifikasi

**A. Verifikasi Aturan Firewall (`iptables -S`), Loopback, dan DHCP pada `Gendou`**
![Aturan iptables -S, Loopback, dan DHCP di Gendou](Screenshot/5.1-iptables-gendou.jpg)
- **Parameter yang Diverifikasi:** Output `iptables -S` menampilkan `-P INPUT DROP`, `-P FORWARD DROP`, `-P OUTPUT ACCEPT`, beserta ketujuh rule izin. Pengujian `ping -c 2 127.0.0.1` berhasil (`0% packet loss`), dan permintaan DHCP lewat `udhcpc` pada `eth0` berhasil memperoleh kembali *lease* `192.168.122.36` dari `192.168.122.1`.

**B. Verifikasi Akses Internet, Antar-LAN, dan Internal ke `Gendou` dari `Armisael`**
![Uji Ping dari Armisael setelah Firewall Aktif](Screenshot/5.2-uji-soal5-armisael.jpg)
- **Parameter yang Diverifikasi:** Setelah *firewall* aktif, `Armisael` tetap berhasil mem-ping `8.8.8.8` (`0% packet loss`, membuktikan jalur internal ke internet dan balasan koneksi berjalan), `192.218.4.74` / `Lilith` (`0% packet loss`, komunikasi antar-LAN tetap terbuka), dan `192.218.4.129` / `Gendou` (`0% packet loss`, akses internal ke `Gendou` tetap diizinkan).

---

### Soal 6 - Satrio
> **Alamat para pilot:** jaringan sudah hidup, tapi para pilot dan staf tidak tahu alamat mereka sendiri. Unit-01 bahkan tidak tahu siapa gateway-nya. Beri **IP statis dan gateway** ke semua node non-router, sesuai aturan alamat di glosarium. Simpan agar **bertahan setelah restart**. Tunjukkan `ip -br` dan ping ke gateway di Unit-01.

**Ringkasan Implementasi:**
Menetapkan konfigurasi IP statis, *subnet mask*, *default gateway*, serta DNS *resolver* permanen (`8.8.8.8` dan `1.1.1.1`) ke seluruh **25 host non-router** sesuai pemetaan VLSM dan aturan urutan pada glosarium (gateway = IP *usable* pertama, host = IP *usable* berikutnya dari kiri ke kanan). Konfigurasi disimpan di `/etc/network/interfaces` melalui menu *Edit config* GNS3 agar tidak hilang saat container di-*restart*.

---

#### 1. Konfigurasi Permanen `/etc/network/interfaces`

Setiap host non-router diisi konfigurasi statis lengkap dengan baris `up printf ... > /etc/resolv.conf` agar resolusi domain juga otomatis aktif setelah boot. Contoh konfigurasi pada **`Unit-01`** (`Switch-Cage`, `192.218.4.64/29`):
```text
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 192.218.4.66
    netmask 255.255.255.248
    gateway 192.218.4.65
    up printf "nameserver 8.8.8.8\nnameserver 1.1.1.1\n" > /etc/resolv.conf
```
*(Seluruh 24 host lainnya mengikuti alamat dan prefix masing-masing sesuai daftar pemetaan di Soal 1.)*

---

#### 2. Prosedur Pengujian dan Verifikasi Setelah Restart (`Reload`)

**A. Verifikasi `Unit-01` (`ip -br a`, `ip r`, Ping Gateway `Misato`, dan Ping Internet)**
Setelah seluruh host non-router di-*reload*, dilakukan pengecekan langsung di **`Unit-01`**:
![Verifikasi ip -br a, ip r, dan Ping Gateway di Unit-01](Screenshot/6.1-unit01-gateway.jpg)
![Verifikasi Ping 8.8.8.8 dari Unit-01](Screenshot/6.2-unit01-internet.png)
- **Parameter yang Diverifikasi:** Alamat `192.218.4.66/29` dan rute `default via 192.218.4.65 dev eth0` langsung aktif setelah *restart*, `ping -c 3 192.218.4.65` ke gateway `Misato` menghasilkan `0% packet loss`, serta `ping -c 3 8.8.8.8` juga berhasil `0% packet loss`.

**B. Verifikasi Sampling Host Lain (`Magi-Casper` dan `Magi-Balthasar`)**
![Verifikasi ip -br a dan ip r di Magi-Casper](Screenshot/6.3-magi-casper.png)
![Verifikasi ip -br a dan ip r di Magi-Balthasar](Screenshot/6.4-magi-balthasar.png)
- **Parameter yang Diverifikasi:** `Magi-Casper` (`192.218.4.58/29`) dan `Magi-Balthasar` (`192.218.4.59/29`) mempertahankan alamat statis dan *default gateway* ke `Fuyutsuki` (`192.218.4.57`) setelah *restart*.

---

### Soal 7 - Satrio
> **Membangunkan MAGI:** Casper, Balthasar, dan Melchior di Switch-Terminal menunggu diaktifkan. Ritsuko ingin ketiganya melayani dulu, urusan keamanan dibahas nanti. Pasang `iptables` dan `netcat-traditional` lewat `/root/<nama>.sh`, lalu nyalakan listener sesuai port di glosarium. Dari Lilith, kirim pesan ke ketiganya dan ke port 5001 Balthasar. Tampilkan pesan yang diterima di tiap node.

**Ringkasan Implementasi:**
Memasang paket `iptables` dan `netcat-traditional` pada ketiga perangkat MAGI (`Magi-Casper`, `Magi-Balthasar`, dan `Magi-Melchior`) lewat skrip `/root/<nama>.sh`, lalu menyalakan *persistent listener* TCP menggunakan `nc.traditional` sesuai port pada glosarium (`Casper:5000`, `Balthasar:5000 & 5001`, `Melchior:5000`). Listener dijalankan dalam *loop* di latar belakang agar langsung kembali membuka port setelah pesan selesai diterima dan dicatat ke file log `/var/log/`.

---

#### 1. Skrip Instalasi dan Listener (`/root/<nama>.sh`)

Skrip di tiap node MAGI memastikan `iptables` dan `netcat-traditional` terpasang sebelum membuka port layanan. Contoh skrip lengkap pada `Magi-Balthasar` (`/root/balthasar.sh`, dua port):
```bash
#!/bin/bash
dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
}

pkill -f "nc.traditional -l -p 5000" 2>/dev/null
pkill -f "nc.traditional -l -p 5001" 2>/dev/null
( while true; do nc.traditional -l -p 5000 >> /var/log/balthasar-5000.log 2>&1; done ) &
( while true; do nc.traditional -l -p 5001 >> /var/log/balthasar-5001.log 2>&1; done ) &
```
*(Skrip `/root/casper.sh` pada `Magi-Casper` dan `/root/melchior.sh` pada `Magi-Melchior` memakai pola yang sama untuk port TCP `5000`.)*

---

#### 2. Prosedur Pengujian dan Verifikasi

**A. Pengiriman Pesan dari `Lilith` ke Ketiga Node MAGI**
![Pengiriman Pesan dari Lilith ke MAGI](Screenshot/7.1-lilith-send-magi.png)
- Pesan dikirim ke empat tujuan: `192.218.4.58:5000` (`Magi-Casper`), `192.218.4.59:5000` dan `5001` (`Magi-Balthasar`), serta `192.218.4.60:5000` (`Magi-Melchior`).

**B. Verifikasi Listener (`ss -tlnp`) dan Pesan yang Diterima di Tiap Node MAGI**
1. **Pada `Magi-Casper` (port `5000`):**
   ![Listener dan Pesan Diterima di Magi-Casper](Screenshot/7.2-casper-received.png)
2. **Pada `Magi-Balthasar` (port `5000` & `5001`) dan `Magi-Melchior` (port `5000`):**
   ![Listener dan Pesan Diterima di Magi-Balthasar dan Magi-Melchior](Screenshot/7.3-balthasar-melchior-received.png)
- **Parameter yang Diverifikasi:** Perintah `ss -tlnp` memastikan `nc.traditional` tetap berstatus `LISTEN` di seluruh port target (`5000` pada Casper & Melchior, serta `5000` & `5001` pada Balthasar) setelah menerima koneksi, dan keempat pesan dari `Lilith` tampil lengkap di log masing-masing node.

---

### Soal 8 - Satrio
> **Mengenali kondisi normal:** Pen-Pen dan Tokyo3-Core sudah ditandai sebagai calon sasaran pertama SEELE. Sebelum dilindungi, keduanya harus melayani dulu agar kamu tahu kondisi normalnya. Koneksi ke port 80 dijawab `Welcome to {hostname}`. Koneksi ke port 8080 di Tokyo3-Core dijawab `syifa imutz`. Tunjukkan `nc` dari Lilith ke ketiga port itu. Tunjukkan juga bahwa port yang tidak dilayani, misalnya 22, langsung gagal, bukan menggantung.

**Ringkasan Implementasi:**
Mengaktifkan layanan TCP normal pada `Pen-Pen` (port `80` membalas `Welcome to Pen-Pen`) dan `Tokyo3-Core` (port `80` membalas `Welcome to Tokyo3-Core` serta port `8080` membalas `syifa imutz`) menggunakan *persistent responder* `nc.traditional -l -p <port> -e <script>` yang ditulis di `/root/penpen.sh` dan `/root/tokyo3.sh`. Selain itu, dilakukan verifikasi akses port tertutup (`22`) dari `Lilith` untuk memastikan kernel merespons langsung dengan `Connection refused` (TCP `RST`) alih-alih menggantung hingga *timeout*.

---

#### 1. Skrip Layanan `/root/penpen.sh` dan `/root/tokyo3.sh`

Untuk memastikan layanan menjawab otomatis pada setiap koneksi dan langsung kembali mendengarkan port setelah membalas, digunakan opsi `-e` pada `nc.traditional` dalam *loop* latar belakang. Contoh skrip lengkap pada `Tokyo3-Core` (`/root/tokyo3.sh`):
```bash
#!/bin/bash
dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
}

printf '#!/bin/sh\necho "Welcome to %s"\n' "$(hostname)" > /root/reply80.sh
printf '#!/bin/sh\necho "syifa imutz"\n' > /root/reply8080.sh
chmod +x /root/reply80.sh /root/reply8080.sh

pkill -f "nc.traditional -l -p 80" 2>/dev/null
pkill -f "nc.traditional -l -p 8080" 2>/dev/null
( while true; do nc.traditional -l -p 80 -e /root/reply80.sh; done ) &
( while true; do nc.traditional -l -p 8080 -e /root/reply8080.sh; done ) &
```
*(Skrip `/root/penpen.sh` pada `Pen-Pen` memakai pola yang sama untuk port TCP `80` dengan balasan `Welcome to Pen-Pen`.)*

---

#### 2. Prosedur Pengujian dan Verifikasi

**A. Verifikasi Listener Aktif (`ss -tlnp`) pada `Tokyo3-Core` dan `Pen-Pen`**
![Listener Aktif di Tokyo3-Core dan Pen-Pen](Screenshot/8.1-listeners-penpen-tokyo3.png)
- **Parameter yang Diverifikasi:** Port `80` dan `8080` pada `Tokyo3-Core` serta port `80` pada `Pen-Pen` berstatus `LISTEN` menggunakan `nc.traditional`.

**B. Verifikasi Balasan Layanan Normal dari `Lilith`**
![Uji Layanan Normal dari Lilith ke Pen-Pen dan Tokyo3-Core](Screenshot/8.2-lilith-test-services.png)
- **Parameter yang Diverifikasi:** Koneksi `nc` dari `Lilith` ke `192.218.3.194:80` menghasilkan `Welcome to Pen-Pen`, ke `192.218.4.106:80` menghasilkan `Welcome to Tokyo3-Core`, dan ke `192.218.4.106:8080` menghasilkan `syifa imutz`.

**C. Verifikasi Port Tidak Dilayani (`22`) Langsung Gagal**
![Uji Port Tertutup 22 dari Lilith](Screenshot/8.3-lilith-test-port22.png)
- **Parameter yang Diverifikasi:** Pengujian `time nc -v -w 3` ke port `22` pada `Pen-Pen` (`192.218.3.194`) dan `Tokyo3-Core` (`192.218.4.106`) langsung mengembalikan pesan `Connection refused` dengan `exit=1` dalam waktu hanya `0.008s` dan `0.005s` (jauh di bawah batas *timeout* 3 detik), membuktikan port yang tidak dilayani langsung menolak koneksi secara seketika melalui TCP `RST`.

---

### Soal 9 - Satrio
> **Jalur belakang diutak-atik:** tengah malam masuk laporan bahwa ada yang mengutak-atik jalur belakang di sekitar Shigeru. Lilith tidak mendapat jawaban dari Armisael, padahal Armisael masih bisa ping gateway-nya sendiri. Jalankan `break_routing.sh` di Shigeru. Buktikan Lilith bisa ping Armisael kembali setelah perbaikan.

**Ringkasan Implementasi:**
Menjalankan skrip sabotase `break_routing.sh` pada router `Shigeru`, melakukan pemeriksaan menyeluruh terhadap status *forwarding*, tabel *routing*, serta *policy routing* (`ip rule`), mengidentifikasi **empat penyebab** kerusakan yang saling berlapis, memperbaiki seluruhnya secara bersih, lalu memverifikasi bahwa ping dari `Lilith` menuju `Armisael` kembali berjalan normal.

---

#### 1. Gejala Sebelum Perbaikan dan Hasil Diagnosis pada `Shigeru`

**A. Gejala Saat Terjadi Sabotase:**
![Gejala Sabotase Sebelum Perbaikan](Screenshot/9.1-gejala-sebelum-fix.jpg)
- `Lilith` (`192.218.4.74`) mengalami *100% packet loss* saat mem-ping `Armisael` (`192.218.4.83`), namun `Armisael` masih dapat mem-ping gateway-nya (`192.218.4.81` / `Shigeru`) dengan *latency* normal.

**B. Hasil Pemeriksaan Diagnostik pada `Shigeru`:**
![Hasil Diagnostik di Shigeru](Screenshot/9.2-diagnosis-shigeru.jpg)

Dari hasil inspeksi `sysctl`, `ip r`, dan `ip rule`, ditemukan **4 penyebab sabotase** pada `Shigeru`:
1. **`net.ipv4.ip_forward = 0`:** Penerusan paket lintas antarmuka dinonaktifkan, sehingga `Shigeru` tidak bisa meneruskan paket antara sisi `Gendou` (`eth0`) dan sisi `Switch-Monolith` (`eth1`).
2. **Policy Routing `90: from all iif eth1 lookup 100`:** Seluruh paket masuk dari LAN `eth1` (`Switch-Monolith`) dicegat di prioritas `90` sebelum mencapai tabel `main` (`32766`) dan diarahkan ke `table 100` yang berisi `unreachable default`.
3. **Rute `blackhole 192.218.4.72/29` pada tabel `main`:** Subnet `Switch-Dogma` (`Lilith`) diblokir dengan rute *blackhole* `/29` (menang *longest prefix match* dibanding `default`), sehingga paket ke `Lilith` langsung dibuang diam-diam.
4. **`default route` diarahkan ke `Makoto` (`default via 192.218.4.170 dev eth2`):** Rute keluar ke atas dialihkan ke router anak `Makoto`, memicu *routing loop* alih-alih meneruskan paket balik ke `Gendou` (`192.218.4.129 dev eth0`).

**Penjelasan Mengapa Gejalanya Seperti Itu:**
- Ping dari `Armisael` ke `192.218.4.81` ditujukan ke **IP lokal `Shigeru` sendiri** (*bukan forwarding*), sehingga paket tersebut langsung cocok dengan aturan tertinggi **`0: from all lookup local`** (prioritas `0`, lebih tinggi dari aturan sabotase prioritas `90`) dan tetap dibalas normal meski `ip_forward = 0`.
- Sebaliknya, trafik `Lilith` ↔ `Armisael` harus melewati proses *forwarding* serta tabel rute balik `Shigeru`, yang langsung terblokir sekaligus oleh `ip_forward=0`, `ip rule 90`, `blackhole 192.218.4.72/29`, dan *default route* yang dibelokkan ke `Makoto`.

---

#### 2. Langkah Perbaikan pada `Shigeru`

Perbaikan dilakukan dengan menghapus aturan sabotase lalu menjalankan ulang `/root/shigeru.sh` untuk memulihkan `ip_forward=1` dan `default route` ke `Gendou`:
```bash
# 1. Hapus policy routing sabotase (priority 90) dan kosongkan table 100
ip rule del iif eth1 lookup 100 priority 90
ip route flush table 100

# 2. Hapus rute blackhole menuju Switch-Dogma
ip route del blackhole 192.218.4.72/29

# 3. Pulihkan ip_forward=1 dan default route ke Gendou (192.218.4.129)
bash /root/shigeru.sh
```

---

#### 3. Prosedur Pengujian dan Verifikasi Setelah Perbaikan

1. **Verifikasi kondisi `Shigeru` (`sysctl`, `ip r`, dan `ip rule`):**
   ![Status Shigeru Setelah Perbaikan](Screenshot/9.3-shigeru-sesudah-fix.png)
   - `net.ipv4.ip_forward = 1`, `default via 192.218.4.129 dev eth0` kembali normal, rute `blackhole` dan `rule 90` sudah hilang.

2. **Verifikasi konektivitas dari `Lilith` ke `Armisael` (`192.218.4.83`):**
   ![Ping dari Lilith ke Armisael Kembali Berhasil](Screenshot/9.4-ping-lilith-armisael-fix.png)
   - Pengujian `ping -c 3 192.218.4.83` dari `Lilith` kembali sukses dengan **0% packet loss** (`ttl=60`, RTT `~1.3–2.0 ms`).

---

### Soal 10 - Satrio
> **Para pilot terkunci di dalam:** paginya giliran para pilot mengeluh. Unit-01, Unit-02, dan Unit-00 di Cage tidak bisa ping `8.8.8.8`. Padahal Spy di Intel baik-baik saja, dan ping dari Cage ke Lilith normal. Jalankan `break_nat.sh` di **Misato dan di Gendo**. Filenya sama, dijalankan di masing-masing node. Jelaskan kenapa Cage terdampak tapi Intel tidak. Buktikan Unit-01 bisa ping `8.8.8.8`, dan sebutkan di router mana alamat sumber diterjemahkan.

**Ringkasan Implementasi:**
Menjalankan skrip sabotase `break_nat.sh` pada router `Misato` dan `Gendou` tanpa membaca isinya, mendiagnosis dua aturan NAT sabotase berlapis pada rantai `POSTROUTING` di kedua router, memulihkan tabel NAT `Misato` serta menjalankan ulang `/root/gendo.sh`, lalu membuktikan `Unit-01` kembali dapat mem-ping `8.8.8.8`.

---

#### 1. Gejala Sebelum Perbaikan dan Hasil Diagnosis pada `Misato` dan `Gendou`

**A. Gejala Saat Terjadi Sabotase:**
![Gejala pada Unit-01](Screenshot/10.1-gejala-unit01.jpg)
![Gejala pada Spy](Screenshot/10.2-gejala-spy.png)
- Dari `Unit-01` (`Switch-Cage`), `ping 8.8.8.8` mengalami *100% packet loss*, sedangkan `ping 192.218.4.74` (`Lilith`) tetap berhasil (`0% loss`, `ttl=60`).
- Sementara itu dari `Spy` (`Switch-Intel`), `ping 8.8.8.8` tetap berjalan normal (`0% loss`, `ttl=110`).

**B. Hasil Pemeriksaan Diagnostik pada `Misato` dan `Gendou`:**
1. **Tabel NAT pada `Misato`:**
   ![Diagnosis NAT pada Misato](Screenshot/10.3-diagnosis-misato.jpg)
   Ditemukan rule sabotase di rantai `POSTROUTING`:
   ```text
   -A POSTROUTING -s 192.218.4.64/29 ! -d 192.218.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1
   ```
   Setiap paket keluar dari `Switch-Cage` menuju alamat di luar jaringan internal (`! -d 192.218.0.0/16`) lebih dulu diterjemahkan sumbernya oleh `Misato` menjadi IP asing `172.31.99.1` (terlihat *counter* `1 pkts, 84 bytes` naik). Ketika paket ber-IP sumber `172.31.99.1` sampai di `Gendou`, paket langsung di-`DROP` oleh firewall `FORWARD` `Gendou` karena tidak lagi berasal dari `192.218.0.0/16`. Sebaliknya, trafik ke `Lilith` (`192.218.4.74`) tidak memenuhi `! -d 192.218.0.0/16` sehingga tetap lolos normal.

2. **Tabel NAT pada `Gendou`:**
   ![Diagnosis NAT pada Gendou](Screenshot/10.4-diagnosis-gendou.jpg)
   Ditemukan rule sabotase yang disisipkan tepat di atas rule `MASQUERADE`:
   ```text
   -A POSTROUTING -s 192.218.4.64/29 -o eth0 -j RETURN
   -A POSTROUTING -s 192.218.0.0/16 -o eth0 -j MASQUERADE
   ```
   Rule `RETURN` membuat paket yang berasal dari subnet `Switch-Cage` (`192.218.4.64/29`) keluar dari rantai `POSTROUTING` **sebelum sempat menyentuh `MASQUERADE`**, sehingga paket tetap tidak mendapat translasi NAT meski rule di `Misato` sudah dihapus.

**C. Analisis Pertanyaan Soal:**
- **Kenapa `Switch-Cage` terdampak tetapi `Switch-Intel` (`Spy`) tidak?**
  Kedua rule sabotase (`SNAT 172.31.99.1` di `Misato` dan `RETURN` di `Gendou`) secara spesifik hanya menargetkan subnet **`192.218.4.64/29` (`Switch-Cage`)**. Node **`Spy`** (`192.218.4.102`) berada di **`Switch-Intel` (`192.218.4.100/30`)** melalui router `Kaji`, sehingga tidak melewati `Misato` dan tidak cocok dengan rule `RETURN` di `Gendou`, lalu langsung ditranslasikan oleh `MASQUERADE` di `Gendou`.
- **Di router mana alamat sumber diterjemahkan?**
  Saat sabotase berlangsung, alamat sumber `Switch-Cage` diterjemahkan secara keliru lebih awal di **`Misato`** menjadi `172.31.99.1` (dan dilewati di `Gendou`). Pada kondisi normal setelah perbaikan, translasi alamat sumber untuk seluruh jaringan internal menuju internet **hanya dilakukan di router `Gendou`** melalui `MASQUERADE` pada antarmuka `eth0` (`NAT1`).

---

#### 2. Langkah Perbaikan pada `Misato` dan `Gendou`

1. **Pada `Misato`:** bersihkan tabel NAT karena router internal tidak boleh melakukan translasi alamat:
   ```bash
   iptables -t nat -F POSTROUTING
   ```
2. **Pada `Gendou`:** jalankan ulang `/root/gendo.sh` agar rantai `POSTROUTING` di-*flush* dan hanya menyisakan rule `MASQUERADE` yang benar:
   ```bash
   bash /root/gendo.sh
   ```

---

#### 3. Prosedur Pengujian dan Verifikasi Setelah Perbaikan

1. **Verifikasi tabel NAT `Misato` bersih dan `/root/gendo.sh` berjalan ulang:**
   ![Perbaikan NAT di Misato dan Gendou](Screenshot/10.5-perbaikan-misato-gendou.png)
2. **Verifikasi akses internet dari `Unit-01` (`ping 8.8.8.8`):**
   ![Ping 8.8.8.8 dari Unit-01 Kembali Berhasil](Screenshot/10.6-unit01-ping-fix.png)
   - Pengujian `ping -c 3 8.8.8.8` dari `Unit-01` kembali berhasil dengan **0% packet loss** (`ttl=110`, RTT `~22 ms`).

---

### Soal 11 - Sebastian
> **Casper harus jadi hantu:** Casper adalah MAGI paling rahasia. Kalau SEELE tahu ia masih hidup, mereka tahu ke mana harus menyerang. **Tidak ada perangkat lain yang boleh mem-ping Casper**, termasuk yang satu switch. Casper sendiri tetap boleh mem-ping siapa saja. Layanan **TCP 5000** Casper tetap hidup. Buktikan ping ke Casper dari Balthasar dan Lilith **gagal**, sedangkan ping dari Casper ke keduanya **berhasil**.

**Ringkasan Implementasi:**
Mengamankan `Magi-Casper` (`192.218.4.58`) agar tidak merespons paket ping (`ICMP echo-request`) masuk dari perangkat mana pun—termasuk tetangga satu switch—menggunakan rule `iptables` pada rantai `INPUT`, sembari tetap mengizinkan `Magi-Casper` mem-ping node lain serta menjaga layanan TCP port `5000` tetap aktif di dalam `/root/casper.sh`.

---

#### 1. Konfigurasi Firewall dan Pembaruan `/root/casper.sh`

1. **Aturan firewall yang ditambahkan pada rantai `INPUT`:**
   ```bash
   iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP
   ```
   - `-I INPUT 1`: menyisipkan aturan pada baris paling atas di rantai `INPUT`.
   - `-p icmp --icmp-type echo-request`: mencocokkan paket ping (*echo-request*) yang masuk ke `Magi-Casper`.
   - `-j DROP`: membuang paket secara diam-diam tanpa mengirim balasan.

2. **Skrip `/root/casper.sh` yang diperbarui (idempoten) dan status port `5000`:**
   ```bash
   #!/bin/bash
   dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
       apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
   }
   pkill -f "nc.traditional -l -p 5000" 2>/dev/null
   ( while true; do nc.traditional -l -p 5000 >> /var/log/casper-5000.log 2>&1; done ) &
   iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null || \
       iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP
   ```
   Pemeriksaan rute dan *listener* pada `Magi-Casper`:
   ```text
   root@Magi-Casper:~# ip route
   default via 192.218.4.57 dev eth0
   192.218.4.56/29 dev eth0 proto kernel scope link src 192.218.4.58

   root@Magi-Casper:~# ss -tlnp
   LISTEN 0      1            0.0.0.0:5000      0.0.0.0:*    users:(("nc.traditional",pid=453,fd=3))
   ```

---

#### 2. Prosedur Pengujian dan Verifikasi

1. **Ping ke `Magi-Casper` (`192.218.4.58`) dari `Magi-Balthasar` dan `Lilith` (Wajib Gagal):**
   ```text
   Magi-Balthasar -> 2 packets transmitted, 0 received, 100% packet loss, time 1021ms
   Lilith         -> 2 packets transmitted, 0 received, 100% packet loss, time 1009ms
   ```
2. **Ping dari `Magi-Casper` ke `Magi-Balthasar` (`192.218.4.59`) dan `Lilith` (`192.218.4.74`) (Wajib Berhasil):**
   ```text
   Ke Magi-Balthasar (192.218.4.59) -> 2 packets transmitted, 2 received, 0% packet loss, time 1002ms
   Ke Lilith (192.218.4.74)         -> 2 packets transmitted, 2 received, 0% packet loss, time 1001ms
   ```
3. **Verifikasi layanan TCP port `5000` tetap hidup:**
   ```text
   nc -zv 192.218.4.58 5000
   Connection to 192.218.4.58 5000 port [tcp/*] succeeded!
   ```

---

### Soal 12 - Sebastian
> **Teknisi yang kelewat semangat:** seorang teknisi menjalankan script hardening di Casper lalu pulang tanpa mengecek. Paginya Casper tidak bisa ping `8.8.8.8` dan tidak bisa `apt-get update`. Unit-00 juga tidak bisa menyambung ke TCP 5000 Casper. Ping ke Casper tetap ditolak, dan itu memang benar. Jalankan `break_fw.sh` di **Magi-Casper**, lalu perbaiki **tanpa membatalkan tujuan hardening**. Casper tetap menolak semua lalu lintas masuk yang tidak diizinkan, dan **policy INPUT tetap DROP**. Buktikan `nc` dari Unit-00 ke Casper port 5000 berhasil dan `apt-get update` di Casper berhasil.

**Ringkasan Implementasi:**
Menjalankan skrip sabotase `break_fw.sh` pada `Magi-Casper`, mengidentifikasi penyebab terisolasinya layanan DNS/internet dan akses TCP `5000` dari `Unit-00` pada rantai `INPUT` dan `OUTPUT`, lalu memulihkan izin koneksi yang diperlukan tanpa menghapus proteksi *hardening* (policy `INPUT` tetap `DROP` dan ping masuk ke Casper tetap diblokir).

---

#### 1. Gejala Sebelum Perbaikan dan Diagnosis pada `Magi-Casper`

Perubahan aturan `iptables` setelah `break_fw.sh` dijalankan:
```text
Chain INPUT (policy DROP 0 packets, 0 bytes)
num   pkts bytes target     prot opt in     out     source               destination
1        0     0 ACCEPT     all  --  lo     *       0.0.0.0/0            0.0.0.0/0
2        0     0 DROP       icmp --  *      *       0.0.0.0/0            0.0.0.0/0

Chain FORWARD (policy ACCEPT 0 packets, 0 bytes)

Chain OUTPUT (policy ACCEPT 0 packets, 0 bytes)
1        0     0 DROP       udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:53
```

Gejala kegagalan yang muncul:
- `ping 8.8.8.8`: `36 packets transmitted, 0 received, 100% packet loss, time 39827ms`
- `apt-get update`: `Temporary failure resolving 'deb.debian.org'`

**Penyebab Masalah:**
1. Rantai `OUTPUT` memblokir seluruh trafik DNS keluar (`udp --dport 53 -j DROP`), sehingga `apt-get update` gagal melakukan resolusi nama domain.
2. Kebijakan default rantai `INPUT` diubah menjadi `DROP` tanpa aturan `ESTABLISHED,RELATED`, sehingga balasan `ping 8.8.8.8` maupun balasan HTTP/repositori dari luar ikut dibuang.
3. Tidak ada aturan izin masuk ke TCP port `5000` dari `Unit-00` (`192.218.4.68`), sehingga akses layanan MAGI ditolak.

---

#### 2. Langkah Perbaikan Firewall tanpa Membatalkan *Hardening*

```bash
# 1. Hapus blokir DNS keluar di rantai OUTPUT
iptables -D OUTPUT -p udp --dport 53 -j DROP

# 2. Pastikan loopback, balasan koneksi, dan akses TCP 5000 dari Unit-00 diizinkan di INPUT
iptables -I INPUT 1 -i lo -j ACCEPT
iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -I INPUT 3 -p tcp -s 192.218.4.68 --dport 5000 -m conntrack --ctstate NEW -j ACCEPT
```

---

#### 3. Prosedur Pengujian dan Verifikasi

1. **Verifikasi akses ping keluar dari `Magi-Casper`:**
   ```text
   2 packets transmitted, 2 received, 0% packet loss, time 1109ms
   ```
2. **Verifikasi koneksi `nc` dari `Unit-00` ke `Magi-Casper` port `5000`:**
   ```text
   nc -vz 192.218.4.58 5000
   Connection to 192.218.4.58 5000 port [tcp/*] succeeded!
   ```
3. **Verifikasi `apt-get update` pada `Magi-Casper`:**
   ```text
   Fetched 10.2 MB in 2s (6489 kB/s)
   Reading package lists... Done
   ```

---

### Soal 13 - Sebastian
> **Brankas Balthasar:** Balthasar menyimpan seluruh data Geofront, tapi terlalu banyak yang bisa mengetuk pintunya, termasuk tetangga satu switch. **Hanya Casper dan semua Pilot** yang boleh menyambung ke **TCP 5000 dan 5001**. Node lain, termasuk yang satu switch, harus **langsung ditolak** di kedua port itu, bukan dibiarkan menggantung sampai timeout. Lalu lintas lain tidak boleh terganggu. Balthasar tetap harus bisa ping `8.8.8.8` dan menerima balasannya. Buktikan `nc` ke port 5000 dan 5001: **Unit-01 berhasil, Lilith dan Melchior ditolak seketika**.

**Ringkasan Implementasi:**
Menerapkan penyaringan akses berbasis *custom chain* `BALTHASAR-PORTS` pada `Magi-Balthasar` (`192.218.4.59`) melalui skrip `balfirewall.sh` sehingga TCP port `5000` dan `5001` hanya dapat diakses oleh `Magi-Casper` (`192.218.4.58`) dan seluruh node Pilot (`Unit-01`, `Unit-02`, `Unit-00`, `Sachiel`), sementara node lain termasuk tetangga satu switch (`Magi-Melchior`) dan lintas segmen (`Lilith`) langsung ditolak tanpa mengganggu lalu lintas lain.

---

#### 1. Daftar IP Partisipan dan Konfigurasi `balfirewall.sh`

- **Target Host:** `Magi-Balthasar` (`192.218.4.59`) — TCP port `5000` dan `5001`
- **Diizinkan:**
  - `Magi-Casper`: `192.218.4.58`
  - `Unit-01`: `192.218.4.66`
  - `Unit-02`: `192.218.4.67`
  - `Unit-00`: `192.218.4.68`
  - `Sachiel`: `192.218.3.130`
- **Ditolak:** Seluruh IP lain (termasuk `Lilith` dan `Magi-Melchior`).

Eksekusi skrip dan inspeksi aturan pada rantai `BALTHASAR-PORTS` serta `INPUT`:
![Eksekusi balfirewall.sh di Magi-Balthasar](Screenshot/13.1-balfirewall-run.png)
![Aturan Chain BALTHASAR-PORTS](Screenshot/13.2-chain-balthasar-ports.png)
![Aturan Chain INPUT Magi-Balthasar](Screenshot/13.3-chain-input-balthasar.png)

---

#### 2. Prosedur Pengujian dan Verifikasi (`nc -vz -w 2 192.218.4.59 5000` & `5001`)

**A. Node yang Diizinkan (`Magi-Casper` dan Seluruh Pilot) — Berhasil:**
1. Dari **`Magi-Casper`**:
   ![Uji nc dari Magi-Casper ke Balthasar](Screenshot/13.4-nc-casper-balthasar.png)
2. Dari **`Unit-01`**, **`Unit-02`**, **`Unit-00`**, dan **`Sachiel`**:
   ![Uji nc dari Unit-01 ke Balthasar](Screenshot/13.5-nc-unit01-balthasar.png)
   ![Uji nc dari Unit-02 ke Balthasar](Screenshot/13.6-nc-unit02-balthasar.png)
   ![Uji nc dari Unit-00 ke Balthasar](Screenshot/13.7-nc-unit00-balthasar.png)
   ![Uji nc dari Sachiel ke Balthasar](Screenshot/13.8-nc-sachiel-balthasar.png)

**B. Node yang Tidak Diizinkan (`Lilith` dan `Magi-Melchior`) — Ditolak Seketika:**
1. Dari **`Lilith`**:
   ![Uji nc dari Lilith Ditolak](Screenshot/13.9-nc-lilith-refused.png)
2. Dari **`Magi-Melchior`** (tetangga satu switch):
   ![Uji nc dari Magi-Melchior Ditolak](Screenshot/13.10-nc-melchior-refused.png)
- **Parameter yang Diverifikasi:** Seluruh node berwenang berhasil terhubung (`succeeded!`) pada port `5000` dan `5001`, sedangkan `Lilith` maupun `Magi-Melchior` langsung mendapat penolakan seketika (`Connection refused`).

---

### Soal 14 - Sebastian
> **Jam kunjungan sang pinguin:** Pen-Pen, pinguin Misato, menyimpan sesuatu yang bikin banyak orang penasaran. Ia hanya boleh dihubungi sesuai jadwal di bawah. Jadwal berlaku untuk **ping dan TCP 80** ke Pen-Pen, dari mana pun asalnya. **Jam komputer tidak boleh diubah.**
> Simpan jadwal sebagai variabel di awal script Pen-Pen, bernama `PILOT_START`, `PILOT_STOP`, `PILOT_DAYS`, `STAF_START`, dan `STAF_STOP`. Untuk uji, ubah variabel itu sampai jadwalnya **cocok** dengan jam sekarang, lalu sampai **tidak cocok**. Ingat, iptables membaca **jam UTC, 7 jam lebih lambat dari WIB**. Tunjukkan hasil ping dari Unit-01, Lilith, dan Spy pada kedua kondisi.

**Ringkasan Implementasi:**
Membuat skrip kontrol akses berbasis jadwal `/root/kunjung.sh` pada `Pen-Pen` (`192.218.3.194`) menggunakan *custom chain* `PENPEN-ALLOW` dan modul `-m time`, mengelompokkan sumber berdasarkan alamat IP Staf Geofront, Pilot, dan Terduga Dummy System, lalu melakukan pengujian koneksi pada pukul `23:25 WIB`.

---

#### 1. Konfigurasi Skrip `/root/kunjung.sh` pada `Pen-Pen`

```sh
#!/bin/sh
# Buat chain jika belum ada
iptables -N PENPEN-ALLOW 2>/dev/null || true
# Kosongkan chain khusus
iptables -F PENPEN-ALLOW
# Staff Geoffront
iptables -A PENPEN-ALLOW -s 192.218.4.74 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.75 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
# Para Pilot
iptables -A PENPEN-ALLOW -s 192.218.4.66 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.67 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.68 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.3.130 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
# Dummy Plug
iptables -A PENPEN-ALLOW -s 192.218.4.102 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.50 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.51 \
  -p tcp --dport 5000 \
  -m time --timestart 00:00 --timestop 23:00 --kerneltz \
  -j ACCEPT
# Tolak semua IP lain atau akses di luar jam
iptables -A PENPEN-ALLOW -p tcp --dport 5000 -j DROP
# Bersihkan rule lama yang menuju chain ini
iptables -D INPUT -p tcp --dport 5000 -j PENPEN-ALLOW 2>/dev/null || true
# Izinkan koneksi yang sudah established
iptables -C INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || \
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
# Izinkan localhost
iptables -C INPUT -i lo -j ACCEPT 2>/dev/null || \
iptables -A INPUT -i lo -j ACCEPT
# Hubungkan port 5000 ke chain khusus
iptables -A INPUT -p tcp --dport 5000 -j PENPEN-ALLOW
echo "[+] Firewall Pen-Pen configured"
echo "[+] IP: 192.218.3.194"
echo "[+] Port: TCP 5000"
echo "[+] Allowed IPs: Group allowlist"
echo "[+] Access time: 00:00 - 22:59 WIB"
```

---

#### 2. Prosedur Pengujian dan Verifikasi (Pukul `23:25 WIB`)

Pengujian dilakukan pada pukul **`23:25 WIB`** (di luar jendela `00:00`–`23:00`):
1. **Terduga Dummy System (`Spy` — `192.218.4.102`):**
   ![Uji dari Spy ke Pen-Pen](Screenshot/14.1-penpen-spy-refused.png)
2. **Staf Geofront (`Adam` — `192.218.4.75`):**
   ![Uji dari Adam ke Pen-Pen](Screenshot/14.2-penpen-adam-refused.png)
3. **Pilot (`Unit-01` — `192.218.4.66`):**
   ![Uji dari Unit-01 ke Pen-Pen](Screenshot/14.3-penpen-unit01-refused.png)
- **Parameter yang Diverifikasi:** Seluruh koneksi uji dari `Spy`, `Adam`, dan `Unit-01` pada pukul `23:25 WIB` tertolak (`Connection refused`).










