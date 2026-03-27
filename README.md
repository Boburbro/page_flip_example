# Page Flip Example

Page Flip paketi yordamida ishlangan qiziqarli Game of Thrones qisqacha tarixi. Dastur sahifalarni kitob varaqlaridek o'girish (page flip) effektini test qilish uchun mo'ljallangan.

## Arxitektura

Loyiha kodlari toza va o'qishli bo'lishi hamda qulay boshqarish maqsadida yangitdan strukturalashtirildi:

```text
lib/
├── data/
│   └── dummy_data.dart            # Barcha 'hardcoded' matn va rasm URL'lari saqlanadi
├── models/
│   └── episode.dart               # Yagona Episode (qism sahifasi) modeli
├── presentation/
│   ├── screens/
│   │   └── home_screen.dart       # Asosiy PageFlipWidget'ni saqlovchi ekran
│   └── widgets/
│       └── demo_page.dart         # Har bir kitob sahifasining ko'rinishini(UI) chizuvchi vidjet
└── main.dart                      # Dasturning kirish nuqtasi (entry point)
```

### Muhim komponentalar

- **Models**: `Episode` klassi yordamida alohida-alohida string ro'yxatlari (titles, subTitles, body, images) bitta o'qishli obyektga birlashtirildi.
- **Data Layer**: Barcha ma'lumotlar `gameOfThronesEpisodes` ro'yxatida saqlanadi. UI qatlami (presentation) ushbu datani shunchaki o'qib, ekranga chizib beradi.
- **Presentation Layer**: `HomeScreen` ekrani `PageFlipWidget` ichida sahifalarni yaratishni tashkillashtiradi, har bir sahifa uchun `DemoPage` ajoyib UI bilan qatlamlarni chizadi (shu jumladan maxsus GIF holatini ham tekshiradi). 

## Ishga tushirish (Getting Started)

1. Depedency'larni yuklab olish uchun:
   ```bash
   flutter pub get
   ```
2. Loyihani ishga tushirish uchun:
   ```bash
   flutter run
   ```
