# Bilişim Kulübü Web Sunucusu Projesi

- **Hazırlayan:** Begüm Kasnak
- **Yayın Portu:** 8056

## Yapılan Adımlar

- **Adım 0 (Depo Kurulumu):** GitHub üzerinde `bsat-kulup-sunucu` deposu oluşturuldu, SSH anahtarı tanımlandı ve yerel dizine klonlandı.
- **Adım 1 (Makine Bilgileri):** `free`, `df`, `nproc` ve `ip` komutları ile sistemin bellek, disk, çekirdek sayısı ve ağ arayüzü bilgileri incelenip `kanitlar/1-makine.txt` dosyasına kaydedildi.
- **Adım 2 (Kulüp Klasörü ve İzinler):** `kulup` grubu oluşturuldu, kullanıcı bu gruba eklendi ve `/srv/kulup` dizininin sahipliği ile `775` (`drwxrwxr-x`) erişim izinleri yapılandırıldı.
- **Adım 3 (Web Sunucusu):** Nginx kuruldu, varsayılan yapılandırma dosyası `8056` portundan ve `/srv/kulup` kök dizininden yayın yapacak şekilde güncellenip servis etkinleştirildi.
- **Adım 4 (Duyuru Betiği ve Zamanlanmış Görev):** `duyurular.txt` dosyasındaki satırları okuyup `/srv/kulup/index.html` sayfasını üreten `duyuru.sh` kabuk betiği yazıldı, çalıştırma izni verildi ve `cron` ile her 5 dakikada bir çalışacak şekilde zamanlandı.
- **Adım 5 (Ağ Kontrolü):** `ss` ve `curl -I` komutları ile sunucunun `8056` portunu dinlediği ve HTTP `200 OK` yanıtı döndürdüğü doğrulandı.
- **Adım 6 (Günlükler):** `journalctl` ile Nginx servis günlükleri ve `/var/log/nginx/access.log` erişim günlüklerinin son 5 satırı incelenip kaydedildi.
- **Adım 7 (Yedekleme):** `/srv/kulup` dizini `tar` komutu ile tarih damgalı `.tar.gz` arşivi olarak `~/yedek` klasörüne yedeklendi ve içerik listesi doğrulandı.

## Yapay Zekâ Kullanımı

Adımlardaki komutların sözdizimini doğrulamak, `nano` ile yapılandırma düzenlerken oluşan hataları gidermek ve `README.md` yapısını düzenlemek amacıyla yapay zekâ desteğinden yararlanıldı; tüm komutlar yerel ortamda çalıştırılarak çıktıları doğrulandı.
