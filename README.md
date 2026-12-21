# Bulut Notları – Ödev 03
`laravel/` Laravel 13 uygulaması (PHP 8.3+), `workers/` Cloudflare Workers sürümü.

## 1. Yerel test (PHP 8.3+, Composer, Git)
    cd laravel
    composer install
    cp .env.example .env          # Windows: copy .env.example .env
    php artisan key:generate
    php artisan test
    php artisan serve             # http://localhost:8000
Ekran görüntüleri: test çıktısı, ana sayfa, /api/ipucu.

## 2. GitHub
Boş, herkese açık bir depo açın; bu klasörün kökünde:
    git init && git add . && git commit -m "Odev 03"
    git branch -M main
    git remote add origin https://github.com/KULLANICI/REPO.git
    git push -u origin main

## 3. GCP Compute Engine
Önce Billing ekranında ücretsiz deneme kredinizi kontrol edin.
Compute Engine > Create instance:
- Bölge: us-central1, us-west1 veya us-east1
- Makine: e2-micro
- Disk: Ubuntu 24.04 LTS (x86), **Standard persistent disk**, en fazla 30 GB (varsayılan "Balanced" ücretlidir)
- Firewall: Allow HTTP traffic
Not: Dış IPv4 adresi saatlik yaklaşık 0,005 $ tutar. Ücretli kaynak istemiyorsanız ve krediniz yoksa eğitmene bildirin.

Listede **SSH** düğmesine basın, sonra (KULLANICI/REPO yerine kendinizinkini yazın):
    curl -O https://raw.githubusercontent.com/KULLANICI/REPO/main/laravel/deploy/kur.sh
    bash kur.sh https://github.com/KULLANICI/REPO.git
Tarayıcıda **http://**DIŞ_IP adresini açın.
Ekran görüntüleri: VM oluşturma ayarları, VM listesi, SSH'de "Hazır" çıktısı, sayfa, /api/ipucu.

## 4. Cloudflare Workers (Node.js 22+)
    cd workers
    npx wrangler@4 login
    npx wrangler@4 deploy
Çıkan https://bulut-notlari.HESAP.workers.dev adresini açın.
Ekran görüntüleri: terminal çıktısı, Cloudflare panelinde Worker, sayfa, /api/ipucu.

## 5. Temizlik
Kanıtları aldıktan sonra VM'i **Delete** edin (Stop yetmez). Disks ve IP addresses ekranlarında kaynak kalmadığını kontrol edip ekran görüntüsü alın.
