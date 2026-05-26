# RDM (Rapor Digital Madrasah) - Multi-Architecture Docker Image

![Platforms](https://img.shields.io/badge/platforms-linux%2Famd64%20%7C%20linux%2Farm64-blue)
![PHP](https://img.shields.io/badge/php-7.4-777bb4)
![Base](https://img.shields.io/badge/base-debian-d70a53)

Image Docker ini adalah implementasi **Rapor Digital Madrasah (RDM)** versi hosting yang telah dioptimalkan untuk berbagai arsitektur. Image ini dirancang khusus agar berjalan ringan dan stabil, baik di server (VPS/PC) maupun perangkat *low-resource* seperti **STB (Set-Top Box) Armbian**.

## 🌟 Fitur Utama
* **Multi-Arch Support**: Mendukung `amd64` (PC/Server) dan `arm64` (STB/Raspberry Pi).
* **Automatic IonCube Loader**: Menggunakan pendeteksi arsitektur otomatis untuk memasang ionCube yang sesuai.
* **Optimization for STB**: Berjalan lancar di perangkat dengan RAM terbatas (0,77 GB - 1 GB).
* **Full Extension Support**: Sudah terpasang ekstensi PHP yang dibutuhkan (`mysqli`, `gd`, `zip`, `curl`).
* **Mod_Rewrite Enabled**: Konfigurasi `.htaccess` otomatis didukung untuk mencegah Error 500.

## 🚀 Cara Menjalankan (Docker Compose)

Gunakan file `docker-compose.yml` berikut untuk menjalankan RDM di perangkat Anda:

```yaml
version: '3.8'

services:
  rdm-app:
    image: derisamedia/rdm-madrasah:latest
    container_name: rdm_madrasah
    ports:
      - "8082:80"
    volumes:
      - rdm_data:/var/www/html
    depends_on:
      - rdm-db
    restart: always

  rdm-db:
    image: mariadb:10.6
    container_name: rdm_db
    environment:
      MYSQL_ROOT_PASSWORD: rdm_password
      MYSQL_DATABASE: rdm_db
      MYSQL_USER: rdm_user
      MYSQL_PASSWORD: rdm_password
    volumes:
      - db_data:/var/lib/mysql
    restart: always

volumes:
  rdm_data:
  db_data:
```

Jalankan perintah:
```bash
docker compose up -d
```

## 🛠️ Konfigurasi Database (First Setup)
Setelah container berjalan, akses `http://[IP-PERANGKAT]:8082` di browser, lalu gunakan detail berikut:

| Parameter | Nilai |
| :--- | :--- |
| **Hostname** | `rdm-db` |
| **User Database** | `rdm_user` |
| **Nama Database** | `rdm_db` |
| **Password Database** | `rdm_password` |

## 📦 Informasi Build (Untuk Developer)
Image ini dibangun menggunakan Docker Buildx untuk mendukung banyak platform sekaligus:
```bash
docker buildx build --platform linux/amd64,linux/arm64 -t derisamedia/rdm-madrasah:latest --push .
```

## 📝 Catatan Tambahan
* **Persistence**: Data Anda aman di dalam Docker Volume (`rdm_data` & `db_data`). Jangan menghapus volume ini kecuali Anda ingin melakukan reset total.
* **Memory**: Jika dijalankan di STB dengan RAM 1GB kebawah, pastikan Anda memiliki swap file yang aktif untuk menjaga stabilitas MariaDB.
* **Maintained by**: Derisamedia (Deri Sahertian)

---
**Disclaimer**: Image Docker ini dikelola oleh komunitas / developer secara *unofficial* (tidak resmi) bertujuan untuk mempermudah dockerisasi. Hak cipta source code Aplikasi RDM sepenuhnya milik [Kementerian Agama Republik Indonesia](https://rdm.kemenag.go.id/).
