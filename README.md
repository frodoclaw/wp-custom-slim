# wp-custom-slim

Custom WordPress image berbasis `php:8.4-fpm-alpine` dengan target lebih ramping daripada image official WordPress.

## Strategi slimming

- Tidak memakai `imagick`, `imagemagick`, atau `ghostscript`
- Tidak menyimpan WordPress di `/usr/src/wordpress` seperti image official
- WordPress langsung ditempatkan di `/var/www/html`
- Hanya install extension yang dianggap penting untuk baseline WP modern: `gd`, `mysqli`, `pdo_mysql`, `zip`, `intl`, `exif`, `opcache`

## Build

```bash
docker build -t wp-custom-slim:test .
```

## Menjalankan stack lokal

Salin file environment dulu:

```bash
cp .env.example .env
```

Lalu jalankan:

```bash
docker compose up -d
```

Secara default web akan terbuka di:

- <http://localhost:8091>

## Catatan

- `gd` tidak ada di base `php:8.4-fpm-alpine`, jadi memang dikompilasi manual di image ini.
- Image ini sengaja mengorbankan kompatibilitas fitur media tertentu yang bergantung pada `imagick`.
- Tujuan utama: baseline WordPress custom yang lebih ringan dari `wordpress:fpm-alpine` official.
