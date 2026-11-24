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
