# Film Pasaportu — Kurulum

Toplam 20-30 dakika sürer, hepsi ücretsiz. Üç hesap açacaksın: TMDB (film bilgileri ve afişler), Supabase (veritabanı), GitHub (siteyi yayınlamak için).

---

## 1. TMDB API anahtarı (5 dk)

1. https://www.themoviedb.org adresine git, sağ üstten **Katıl** de ve hesap aç. E-postanı onayla.
2. Profil resmine tıkla, **Ayarlar** > soldan **API**'ye gir.
3. **API anahtarı oluştur** de, tür olarak **Developer** seç, şartları kabul et.
4. Formda kullanım amacına "kişisel film günlüğü sitesi" yazman yeterli. Adres bilgileri istiyor, kendi bilgilerini gir.
5. Açılan sayfada **API Key** (kısa olan, uzun "Read Access Token" değil) değerini kopyala. Bunu 3. adımda kullanacağız.

## 2. Supabase veritabanı (10 dk)

1. https://supabase.com adresine git, **Start your project** de, GitHub hesabınla giriş yap (GitHub hesabın yoksa önce 4. adımın ilk maddesini yap).
2. **New project** de. İsim: `film-pasaportu`. Veritabanı şifresi belirle (bir yere not al). Bölge olarak **Central EU (Frankfurt)** seç. **Create** de, 1-2 dakika kurulmasını bekle.
3. Soldaki menüden **SQL Editor** > **New query**. Bu klasördeki `supabase.sql` dosyasının içini kopyalayıp yapıştır, **Run** de. "Success" yazmalı.
4. Kendi kullanıcını oluştur: **Authentication** > **Users** > **Add user** > **Create new user**. E-postanı ve bir şifre gir, **Auto Confirm User** işaretli olsun. Siteye bununla gireceksin.
5. Başkası kayıt olamasın diye: **Authentication** > **Sign In / Providers** (bazı sürümlerde **Settings**) > **Allow new users to sign up** seçeneğini kapat, kaydet.
6. **Project Settings** > **API** (veya **Data API** / **API Keys**) bölümünden iki şeyi kopyala:
   - **Project URL** (ör. `https://abcdefgh.supabase.co`)
   - **anon public** anahtarı (uzun bir metin)

## 3. config.js dosyasını doldur (2 dk)

`config.js` dosyasını Not Defteri ile aç, tırnak içindeki `BURAYA...` yazan yerlere kopyaladığın değerleri yapıştır, kaydet.

> Bu noktada `index.html` dosyasına çift tıklayıp sitenin bilgisayarında çalıştığını deneyebilirsin. Giriş yap, bir film ara.

## 4. GitHub Pages'te yayınla (10 dk)

1. https://github.com hesabın yoksa aç.
2. Sağ üstteki **+** > **New repository**. İsim: `film-pasaportu`. **Public** seçili olsun (ücretsiz Pages için gerekli). **Create repository** de.
3. Açılan sayfada **uploading an existing file** bağlantısına tıkla. Bu klasördeki dosyaların hepsini (`index.html`, `style.css`, `app.js`, `config.js`) sürükle bırak. Aşağıdan **Commit changes** de.
4. Repo'da **Settings** > soldan **Pages**. **Branch** kısmında `main` ve `/ (root)` seç, **Save** de.
5. 1-2 dakika sonra aynı sayfanın üstünde adresin çıkar: `https://KULLANICI-ADIN.github.io/film-pasaportu/`. Yer imlerine ekle, bitti 🎬

---

## Güvenlik notları

- Site herkese açık bir adreste ama **veriler sadece senin**: girişsiz kimse bir şey göremez, kayıt da kapalı. Veritabanındaki kurallar (RLS) her kullanıcının sadece kendi kayıtlarını görmesine izin veriyor.
- `config.js` içindeki Supabase **anon** anahtarının görünür olması normal, bu anahtar herkese açık olacak şekilde tasarlandı. Asıl koruma RLS kuralları ve girişte.
- TMDB anahtarı da sayfada görünür. Sadece film bilgisi okumaya yarar. İçin rahat etmezse TMDB'den yenisini alıp `config.js`'te değiştirebilirsin.
- Supabase'in **service_role** anahtarını asla bu dosyaya yazma.

## Bir şey değiştirmek istersen

`config.js` veya başka bir dosyayı değiştirdiğinde GitHub'da o dosyayı açıp kalem ikonuyla düzenleyebilir ya da yeniden yükleyebilirsin. Site 1-2 dakika içinde güncellenir.

Not: Supabase ücretsiz projeleri uzun süre (yaklaşık bir hafta) hiç kullanılmazsa uyku moduna alınabiliyor. Öyle olursa Supabase panelinden projeyi tek tıkla yeniden başlatırsın, veriler silinmez.
