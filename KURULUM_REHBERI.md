# 📱 Şef Tonton — GitHub Pages + PWA + APK Kurulum ve Güncelleme Rehberi

Bu klasör artık **1. Yöntem (GitHub Pages + Offline PWA + PWABuilder APK)** için tamamen hazırdır.

---

## 1️⃣ Adım: GitHub'a Yükle (Sadece 1 Kez)

1. [GitHub.com](https://github.com/new) üzerinden yeni bir **Public** depo (repository) oluştur (örnek ad: `chef-tonton`).
   - *"Add a README file"* kutusunu **işaretleme**, boş oluştur.
2. Mac'te Terminal'i açıp aşağıdaki komutları çalıştır (`KULLANICI_ADIN` yerine kendi GitHub kullanıcı adını yaz):

```bash
cd "/Users/berkay.gok/Desktop/Otomasyon Gemini"
git remote add origin https://github.com/KULLANICI_ADIN/chef-tonton.git
git push -u origin main
```

---

## 2️⃣ Adım: GitHub Pages'i Aç (Sadece 1 Kez)

1. GitHub deponda **Settings** → sol menüden **Pages** bölümüne gir.
2. **Build and deployment → Source** kısmını **`GitHub Actions`** olarak seç.
3. Üstteki **Actions** sekmesinden `Deploy Chef Tonton PWA to GitHub Pages` işinin yeşil tik (`✓`) almasını bekle (~30 saniye).
4. Oyunun şu adreste yayında olacak:
   `https://KULLANICI_ADIN.github.io/chef-tonton/`

---

## 3️⃣ Adım: Telefona Uygulama veya APK Olarak Kur

### Seçenek A — En Hızlı Kurulum (Doğrudan Chrome'dan)
1. Android telefonunda **Chrome** ile `https://KULLANICI_ADIN.github.io/chef-tonton/` linkini aç.
2. Oyun ana ekranında çıkan yeşil **`📲 UYGULAMA YÜKLE`** butonuna (veya Chrome sağ üst `⋮` → **Uygulamayı Yükle**) dokun.
3. Şef Tonton ikonu ana ekranına gelir; tam ekran, adres çubuksuz ve **internetsiz** çalışır!

### Seçenek B — Gerçek `.apk` Dosyası İndirip Kurmak (PWABuilder)
1. Bilgisayarında **[pwabuilder.com](https://www.pwabuilder.com/)** adresine gir.
2. GitHub Pages linkini (`https://KULLANICI_ADIN.github.io/chef-tonton/`) yapıştırıp **Start** de.
3. **Package For Stores → Android → Generate Package** ile `.zip` paketini indir.
4. İçindeki `.apk` dosyasını telefonuna atıp 1 kez kur!

---

## 4️⃣ Adım: Oyunu Sürekli Güncelleme (10 Saniye!)

Oyunu her geliştirdiğimizde tek yapman gereken Terminal'de şu komutu çalıştırmak:

```bash
./guncelle.sh "Yeni bolumler eklendi"
```

**Arka planda otomatik olanlar:**
- `ChefTonton_v5_Mobil.html` dosyası otomatik `index.html` ile eşitlenir ve GitHub'a gönderilir.
- GitHub Actions her yayında `sw.js` önbellek sürüm numarasını (`v2-...`, `v3-...`) otomatik değiştirir.
- Telefonundaki uygulama (hem PWA hem PWABuilder APK) bir sonraki açılışta yeni sürümü indirir ve altta **`✨ Yeni sürüm indirildi! [GÜNCELLE]`** uyarısı çıkar — tek dokunuşla oyun kaydın silinmeden son sürüme geçersin!
