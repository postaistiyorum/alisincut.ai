# ALISIN PLAN V4 - Render paketi

# ALISIN Günlük Asistan V4 | Birleşik PWA

**Tek uygulama:** görevler çevrimdışı cihazda saklanır; hesap bağlantısı kurulduktan sonra internet geldiğinde Supabase ile eşitlenir. AI, bildirimler ve ses girişi de aynı ekrandadır. Bu paket henüz yayımlanmadı veya cihazlara kurulmadı.

## PC kurulumu ve ilk çalıştırma
1. ZIP'i açın, Node.js 22+ kurun.
2. `npm install` çalıştırın.
3. Supabase projesi oluşturup `schema.sql` dosyasını SQL Editor'de çalıştırın. Mevcut veritabanı varsa önce yedek alın.
4. `.env.example` dosyasını `.env` olarak kopyalayın ve Supabase URL, publishable, service role anahtarlarını girin. OpenAI ve VAPID anahtarları ek özellikler için gereklidir.
5. `npx web-push generate-vapid-keys` ile bildirim anahtarlarını oluşturun.
6. `npm start` komutunu çalıştırın ve PC'de `http://localhost:3000` açın. Chrome/Edge menüsünden **Uygulamayı yükle** seçeneğini kullanın.

## Telefon kurulumu
1. Bu Node uygulamasını **HTTPS** adresinde, sürekli çalışan sunucuya yayımlayın. `localhost` telefonun kendisini ifade eder; PC adresi değildir.
2. Telefonda aynı HTTPS adresini açın. Android Chrome'da **Ana ekrana ekle / Uygulamayı yükle**, iPhone Safari'de **Paylaş > Ana Ekrana Ekle** seçeneklerini kullanın.
3. Her iki cihazda aynı Supabase hesabıyla giriş yapın. Her cihazda bildirim izni ayrı verilir.

## Veri birleştirme
- V2/V3 JSON dışa aktarmalarını **JSON içe aktar** düğmesiyle alın. Aynı kimlikte içe aktarılan kayıt yerel kaydı günceller.
- İlk aktarım öncesi JSON yedeği alın. Önceki tarayıcı localStorage verileri otomatik alınmaz.
- Çevrimdışı değişiklikler `dirty` olarak cihazda kalır. İnternet geldiğinde veya **Şimdi eşitle** ile gönderilir.
- İki cihaz aynı görevi çevrimdışıyken değiştirirse çakışma işaretlenir ve yerel veri korunur; otomatik çözüm yapılmaz. JSON yedeği alıp manuel karşılaştırın.
- Kullanıcı değiştirmek için çıkış yaptığınızda yerel veriler korunur; **ortak cihazda farklı kullanıcı hesapları arasında yerel veri izolasyonu henüz yoktur**. Bu sürümü tek kişilik cihazda kullanın.

## Kısıtlar
- AI ve Web Push gerçek anahtarlar ve çalışan sunucu gerektirir. Ses tanıma tarayıcıya bağlıdır.
- Çevrimdışı PWA ilk açılışta internetten yüklenip service worker kurulmuş olmalıdır. Daha sonra ağ olmadan açılabilir.
- Sunucu kapalıyken otomatik push gönderimi yapılamaz.
- `public/` klasörüne hiçbir secret koymayın.
- Senkronizasyon 5000 görev ile sınırlı örnek uygulamadır; zaman damgası cihaz saatine dayanır. Çok cihazlı eşzamanlı değişikliklerde üretim düzeyi conflict resolution ve transactional queue henüz yoktur.
- Yayın öncesi hesap güvenliği, rate limit, test, yedekleme ve gizlilik değerlendirmesi gerekir.

## Kontrol
`npm run check` JS sözdizimini doğrular. Gerçek hesapla uçtan uca test ve mobil yükleme ayrıca yapılmalıdır.


## Render ayarları
Language: Node; Build Command: `npm ci`; Start Command: `npm start`; Branch: `main`. Secret değerleri yalnızca Render Environment alanına girin. Ücretsiz sunucu uykuya geçtiğinde hatırlatmalar zamanında çalışmayabilir. Canlıya çıkmadan önce güvenlik ve gerçek hesap testleri gereklidir.
