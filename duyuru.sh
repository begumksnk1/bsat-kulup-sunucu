#!/bin/bash
TARIH=$(date "+%Y-%m-%d %H:%M:%S")
cat << HTML > /srv/kulup/index.html
<!DOCTYPE html>
<html lang="tr">
<head><meta charset="UTF-8"><title>Kulüp Sunucusu</title></head>
<body>
  <h1>BSAT Kulüp Duyuru Panosu</h1>
  <p>Sunucu aktif! Son güncelleme: <strong>$TARIH</strong></p>
</body>
</html>
HTML
