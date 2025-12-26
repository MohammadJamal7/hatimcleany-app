# Quick Setup Guide - Arabic Localization

## ✅ What's Complete

### Code Changes (All Done)
- ✅ Model: `CleaningService` now has `nameAr` and `descriptionAr` fields
- ✅ Service: `SupabaseService` maps `name_ar` and `description_ar` from database
- ✅ Widget: `ServiceCard` displays localized content automatically
- ✅ Screen: `ServiceDetailsScreen` displays localized content automatically

### Database Changes (Pending - You Must Run SQL)
- ⏳ Add columns: `name_ar`, `description_ar` to `services` table
- ⏳ Fill 10 services with Arabic translations

---

## 🚀 What You Need To Do

### Step 1: Run SQL in Supabase
```
1. Open: https://app.supabase.com
2. Select your project: "hatimcleany"
3. Click: "SQL Editor" (left sidebar)
4. Click: "New Query"
5. Open file: ARABIC_SETUP.sql (in your project root)
6. Copy ALL content
7. Paste into Supabase SQL Editor
8. Click: "Run"
9. Wait for success message
```

### Step 2: Verify Database
The script will show you a table with all services and their Arabic translations.

### Step 3: Test in App
```bash
# Terminal - restart your app
flutter run

# Or in VS Code:
# - Press 'r' to hot reload
# - Or 'R' for hot restart
```

### Step 4: Switch Language
1. Open the app
2. Go to **Profile** screen (bottom right)
3. Click language dropdown
4. Select **العربية** (Arabic)
5. All service names and descriptions should now display in Arabic

---

## 📋 Files Modified/Created

| File | Change | Status |
|------|--------|--------|
| `lib/models/cleaning_service.dart` | Added nameAr, descriptionAr fields | ✅ Done |
| `lib/services/supabase_service.dart` | Updated mapping for AR columns | ✅ Done |
| `lib/widgets/cards.dart` | Added localization logic to ServiceCard | ✅ Done |
| `lib/screens/service_details_screen.dart` | Added localization logic to details | ✅ Done |
| `ARABIC_SETUP.sql` | SQL to add columns & data (NEW FILE) | ⏳ Run this |
| `ARABIC_IMPLEMENTATION.md` | Detailed documentation (NEW FILE) | ℹ️ Reference |

---

## 🎯 How the Localization Works

```dart
// When user selects Arabic in Profile:
final locale = Localizations.localeOf(context);

if (locale.languageCode == 'ar') {
  // Show Arabic versions from database
  serviceTitle = service.nameAr;  // تنظيف المنزل العام
  description = service.descriptionAr;
} else {
  // Show English versions
  serviceTitle = service.name;  // General House Cleaning
  description = service.description;
}
```

---

## ✨ Features After Setup

- [x] Services display in correct language instantly
- [x] Language preference persists across sessions
- [x] Switching language rebuilds entire app UI
- [x] RTL support for Arabic text (automatic)
- [x] All 10 services translated

---

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| Arabic text shows as "null" | Run the SQL script in Supabase |
| Services still show English when Arabic selected | Hot restart app: Press 'R' in terminal |
| Column already exists error in SQL | Ignore it - columns are already there |
| Services don't refresh on language change | Hard close app and reopen |

---

## 📚 Translation Reference

All 10 services are translated to Arabic:

1. General House Cleaning → تنظيف المنزل العام
2. Deep Cleaning → التنظيف العميق
3. Kitchen Cleaning → تنظيف المطبخ
4. Bathroom Cleaning → تنظيف الحمام
5. Window Cleaning → تنظيف النوافذ
6. Carpet Cleaning → تنظيف السجاد
7. Laundry Service → خدمة الغسيل
8. Furniture Cleaning → تنظيف الأثاث
9. Post Construction Cleaning → تنظيف بعد البناء
10. Commercial Cleaning → التنظيف التجاري

---

## ⏱️ Estimated Time

- Running SQL: **2-3 minutes**
- Testing in app: **5 minutes**
- **Total: ~10 minutes**

---

## 🎉 Next Steps After Setup

1. Test all screens with both languages
2. Add any missing Arabic UI strings to `app_localizations.dart`
3. Implement admin panel to edit service translations
4. Add image upload to Supabase Storage
5. Integrate payment gateway

---

**Questions?** Check `ARABIC_IMPLEMENTATION.md` for detailed information.
