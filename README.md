# Todo List Flutter App with Authentication

هذا مشروع To-Do List بـ Flutter مع تسجيل دخول وتسجيل مستخدمين (email/password) وتخزين اسم المستخدم في Firestore.

## خطوات التشغيل الأولية (محلياً)
1. ثبت Flutter SDK من: https://docs.flutter.dev/get-started/install
2. فعل Firebase في المشروع:
   - أنشئ مشروع في Firebase Console.
   - فعل Authentication بإيميل/باسورد.
   - أضف تطبيق Android/iOS/Web واحصل على ملفات التكوين:
     - `google-services.json` للأندرويد
     - `GoogleService-Info.plist` للـ iOS
     - أو استخدم خيارات `FirebaseOptions` للويب.
   - ضع ملفات التكوين في أماكنها حسب توثيق Firebase لـ Flutter.

3. من مجلد المشروع شغّل:
   ```bash
   flutter pub get
   flutter run
   ```

## مكونات المشروع
- تسجيل ودخول: `lib/providers/user_provider.dart`, `lib/screens/login_screen.dart`, `lib/screens/register_screen.dart`
- إدارة المهام: `lib/providers/tasks_provider.dart`
- الشاشة الرئيسية: `lib/screens/home_screen.dart` تعرض المهام وتسمح بالخروج.
- `main.dart` يحدد الشاشة الابتدائية حسب إذا المستخدم متسجل دخول أو لا.

## ملاحظات
- لازم تضيف إعدادات Firebase صحيح (ملفات أو كود).  
- لو عايز تستخدم الاسم بدل الإيميل للدخول لازم تبني طبقة بحث عن username من Firestore ثم تجيب الإيميل وتسجل دخول.
