# Portal Berita Flutter

Aplikasi Flutter untuk membaca berita dengan backend Laravel.

## 📋 Fitur

- ✅ Tampilkan daftar berita
- ✅ Lihat detail berita lengkap
- ✅ Tampilkan komentar berita
- ✅ Sinkronisasi user dengan Firebase

## 🚀 Cara Menjalankan

### 1. Setup Flutter Project

```bash
cd portal_berita_flutter
flutter pub get
```

### 2. Update API URL

Buka `lib/services/api_service.dart` dan update `baseUrl`:

```dart
static const String baseUrl = 'http://YOUR_LARAVEL_API_URL/api';
```

Untuk development lokal dengan emulator:
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

### 3. Jalankan Aplikasi

```bash
flutter run
```

## 📁 Struktur Folder

```
lib/
├── main.dart                 # Entry point
├── models/                   # Data models
│   ├── news_model.dart
│   ├── comment_model.dart
│   └── user_model.dart
├── services/
│   └── api_service.dart      # API calls
├── screens/
│   └── home_screen.dart      # UI screens
└── widgets/
    ├── news_card.dart
    └── comment_widget.dart
```

## 🔌 API Endpoints yang Digunakan

- `GET /api/news` - Daftar berita
- `GET /api/news/{id}` - Detail berita
- `GET /api/news/{id}/comments` - Komentar berita
- `POST /api/users/sync` - Sinkronisasi user
- `GET /api/users/{firebaseUid}` - Get user
- `PUT /api/users/{firebaseUid}` - Update user

## 📦 Dependencies

- `http: ^1.1.0` - HTTP requests
- `shared_preferences: ^2.2.0` - Local storage
- `intl: ^0.19.0` - Date formatting
- `cached_network_image: ^3.3.0` - Image caching
- `firebase_core: ^2.24.0` - Firebase integration
- `firebase_auth: ^4.10.0` - Firebase Auth

## 🛠️ Development Tips

- Gunakan Flutter DevTools: `flutter pub global run devtools`
- Hot reload: tekan `R` di terminal
- Lihat logs: `flutter logs`

## 📝 TODO

- [ ] Implementasi Firebase Auth
- [ ] Add comment functionality
- [ ] Search & filter berita
- [ ] Bookmark berita
- [ ] User profile
- [ ] Admin dashboard

---

**Last Updated:** December 11, 2025
