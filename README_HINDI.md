# MY CREDIT – Source Code + APK Build

यह शुरुआती संस्करण Offline-first उधार खाता ऐप है। इसमें ग्राहक, उधार, जमा, बाकी रकम, लेन-देन हिस्ट्री और CSV रिपोर्ट हैं।

## 1) बिना इंटरनेट इस्तेमाल
- `www` फोल्डर की फाइलें ऐप का मुख्य हिस्सा हैं।
- ग्राहक और लेन-देन इस डिवाइस के browser/app में सेव होते हैं।
- पहले परीक्षण के लिए `www/index.html` को कंप्यूटर में खोलें।
- बेहतर PWA/ऑफलाइन व्यवहार के लिए इसे HTTPS वेबसाइट पर होस्ट करें या Android APK बनाएं।

## 2) Android APK GitHub से बनाएं
1. GitHub पर नया repository बनाएं, उदाहरण: `my-credit`.
2. इस ZIP की सभी फाइलें repository में upload करें।
3. GitHub में **Actions** खोलें।
4. **Build MY CREDIT Android APK** workflow चुनें और **Run workflow** दबाएं।
5. Build पूरा होने पर workflow के Artifacts में `MY-CREDIT-APK` डाउनलोड करें। उसके अंदर APK होगा।
6. अपने Android फोन में APK इंस्टॉल करें। फोन में “Install unknown apps” की अनुमति माँगी जा सकती है।

## 3) कंप्यूटर पर चलाना
- `www/index.html` को ब्राउज़र में खोलकर उपयोग कर सकते हैं।
- या GitHub Pages/किसी HTTPS hosting पर `www` की सामग्री publish करें।
- Android और कंप्यूटर में एक ही डेटा अपने-आप साझा करने के लिए नीचे Cloud Sync सेट करना जरूरी है।

## 4) मोबाइल और कंप्यूटर Sync (वैकल्पिक)
Sync के लिए Supabase का मुफ्त प्रोजेक्ट बनाएं:
1. https://supabase.com पर project बनाएं।
2. Project Settings → API से **Project URL** और **anon/public key** लें।
3. Supabase SQL Editor में `supabase_schema.sql` की पूरी SQL चलाएं।
4. Authentication → Providers में **Anonymous Sign-ins** चालू करें।
5. `www/config.js` में URL और anon key भरें।
6. यही updated फाइलें GitHub पर upload करके नया APK build करें और कंप्यूटर पर भी updated web app खोलें।

**महत्वपूर्ण:** बिना Supabase configuration के ऐप पूरी तरह local/offline चलेगा, लेकिन डिवाइसों के बीच Sync नहीं होगा। Sync के लिए दोनों डिवाइसों पर इंटरनेट और एक ही Supabase project/config जरूरी है। यह संस्करण anonymous account से sync करता है; ऐप का डेटा मिटाने/रीइंस्टॉल करने से पहले backup CSV export कर लें।

## 5) सुरक्षा / सावधानी
- यह प्रारंभिक उपयोगी संस्करण है, बैंकिंग/लेखा-ऑडिट प्रमाणित सॉफ्टवेयर नहीं।
- ग्राहक का फोन नंबर और उधार डेटा निजी रखें। अपना Supabase project सुरक्षित रखें।
- नियमित रूप से CSV export करके backup रखें।
- SMS भेजने की सुविधा फोन/SMS provider के शुल्क पर निर्भर करती है। WhatsApp share बटन मैसेज तैयार करके शेयर करता है; खुद से मैसेज नहीं भेजता।
