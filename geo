<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="UTF-8">
<title>Coğrafi Bakış</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Leaflet Harita CSS -->
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #1c1c1c 50%, #f2f2f2 50%);
        color: #000;
    }

    header {
        background: #222;
        color: white;
        padding: 15px;
        text-align: center;
        font-size: 26px;
        letter-spacing: 1px;
    }

    nav {
        display: flex;
        justify-content: center;
        gap: 20px;
        background: #333;
        padding: 12px;
    }

    nav a {
        color: #fff;
        text-decoration: none;
        font-weight: bold;
        letter-spacing: 0.5px;
    }

    nav a:hover {
        color: #ffa600;
    }

    .container {
        display: flex;
        padding: 20px;
    }

    .sidebar {
        width: 300px;
        padding: 20px;
        background: rgba(255,255,255,0.5);
        border-radius: 10px;
        margin-right: 20px;
    }

    .sidebar h2 {
        margin-top: 0;
    }

    .content {
        flex: 1;
        padding: 20px;
        background: rgba(255,255,255,0.7);
        border-radius: 10px;
    }

    #map {
        height: 500px;
        border-radius: 10px;
        margin-top: 20px;
    }

</style>
</head>
<body>

<header>🌍 Coğrafi Bakış</header>

<nav>
    <a href="#">Anasayfa</a>
    <a href="#">Fiziki Coğrafya</a>
    <a href="#">Beşeri Coğrafya</a>
    <a href="#">Veri Kaynakları</a>
    <a href="#">Hakkında</a>
</nav>

<div class="container">
    <div class="sidebar">
        <h2>Veri Kategorileri</h2>

        <h3>🌋 Fiziki Coğrafya</h3>
        <ul>
            <li>Dağlar</li>
            <li>Akarsular</li>
            <li>Göller</li>
            <li>Jeoloji</li>
            <li>Topografya</li>
            <li>İklim</li>
        </ul>

        <h3>🏙️ Beşeri Coğrafya</h3>
        <ul>
            <li>Nüfus</li>
            <li>Yerleşme</li>
            <li>Ulaşım</li>
            <li>Ekonomik faaliyetler</li>
            <li>Kültürel veriler</li>
        </ul>
    </div>

    <div class="content">
        <h2>Etkileşimli Harita</h2>
        <p>Aşağıdaki harita üzerinde coğrafi katmanları görüntüleyebilirsiniz. İleride tüm fiziki ve beşeri veri setleri buraya eklenecek.</p>

        <div id="map"></div>
    </div>
</div>

<!-- Leaflet JS -->
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<script>
    // Harita temel ayarları
    const map = L.map('map').setView([39.0, 35.0], 6);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '© OpenStreetMap Katkıcıları'
    }).addTo(map);

    // Örnek GeoJSON (placeholder)
    // Gerçek veri eklememi istiyorsan Türkiye illeri GeoJSON ekleyebilirim
    const sampleData = {
        "type": "FeatureCollection",
        "features": [{
            "type": "Feature",
            "properties": {"name": "Örnek Alan"},
            "geometry": {
                "type": "Polygon",
                "coordinates": [[[33, 39], [34, 39], [34, 40], [33, 40], [33, 39]]]
            }
        }]
    };

    L.geoJSON(sampleData, {
        style: {color: "red", weight: 2}
    }).addTo(map);
</script>

</body>
</html>
