import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  late Map<String, String> _localizedStrings;

  Future<bool> load() async {
    _localizedStrings = locale.languageCode == 'ar'
        ? _ar
        : _en;
    return true;
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  // English Translations
  static const Map<String, String> _en = {
    // Auth
    'login': 'Login',
    'register': 'Register',
    'email': 'Email',
    'password': 'Password',
    'confirm_password': 'Confirm Password',
    'forgot_password': 'Forgot Password?',
    'sign_up': 'Sign Up',
    'already_have_account': 'Already have an account?',
    'dont_have_account': "Don't have an account?",
    'login_success': 'Login successful',
    'register_success': 'Registration successful',
    'invalid_email': 'Please enter a valid email',
    'password_mismatch': 'Passwords do not match',
    'logout': 'Logout',
    'logout_confirm': 'Are you sure you want to logout?',

    // Home
    'home': 'Home',
    'services': 'Services',
    'featured': 'Featured Services',
    'all_services': 'All Services',
    'categories': 'Categories',

    // Services
    'service_details': 'Service Details',
    'price': 'Price',
    'duration': 'Duration',
    'description': 'Description',
    'book_now': 'Book Now',
    'add_to_cart': 'Add to Cart',
    'minutes': 'minutes',

    // Booking
    'booking': 'Booking',
    'select_date': 'Select Date',
    'select_time': 'Select Time',
    'address': 'Address',
    'full_address': 'Full Address',
    'phone': 'Phone',
    'confirm_booking': 'Confirm Booking',
    'booking_confirmed': 'Booking Confirmed!',

    // Order History
    'order_history': 'Order History',
    'orders': 'Orders',
    'upcoming': 'Upcoming',
    'completed': 'Completed',
    'cancelled': 'Cancelled',
    'no_orders': 'No orders yet',
    'order_date': 'Order Date',
    'status': 'Status',

    // Profile
    'profile': 'Profile',
    'edit_profile': 'Edit Profile',
    'change_password': 'Change Password',
    'old_password': 'Old Password',
    'new_password': 'New Password',
    'language': 'Language',
    'settings': 'Settings',
    'about': 'About',
    'privacy_policy': 'Privacy Policy',
    'request_delete_account': 'Request Account Deletion',
    'delete_account': 'Delete Account',
    'delete_account_confirm': 'Are you sure you want to request account deletion? This action cannot be undone. You will receive an email confirmation.',

    // Ratings & Reviews
    'ratings': 'Ratings & Reviews',
    'rate_service': 'Rate This Service',
    'your_review': 'Your Review',
    'submit_review': 'Submit Review',
    'rating': 'Rating',
    'review_submitted': 'Thank you for your review!',

    // Booking
    'contact_information': 'Contact Information',
    'additional_notes': 'Additional Notes',
    'notes_optional': 'Notes (Optional)',
    'special_requests': 'Any special requests?',
    'selected': 'Selected',

    // Admin
    'admin_panel': 'Admin Panel',
    'manage_services': 'Manage Services',
    'manage_bookings': 'Manage Bookings',
    'manage_users': 'Manage Users',
    'add_service': 'Add Service',
    'edit_service': 'Edit Service',
    'delete_service': 'Delete Service',

    // Common
    'save': 'Save',
    'cancel': 'Cancel',
    'delete': 'Delete',
    'edit': 'Edit',
    'back': 'Back',
    'next': 'Next',
    'loading': 'Loading...',
    'error': 'Error',
    'success': 'Success',
    'confirm': 'Confirm',
    'name': 'Name',
    'required_field': 'This field is required',

    // Privacy Policy
    'privacy_policy_title': 'Privacy Policy',
    'accept': 'Accept',
    'decline': 'Decline',
    'privacy_policy_content': 'PRIVACY POLICY\n\nEffective Date: December 2024\n\nWelcome to Hatim Cleaners, your trusted professional cleaning services provider. We are committed to protecting your privacy and ensuring you have a positive experience. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application.\n\n1. INFORMATION WE COLLECT\nWe collect information you provide directly, including:\n- Account information (name, email, phone number, address)\n- Booking details (service type, location, dates, times, special requests)\n- Payment information (processed securely through third-party providers)\n- Communication data (messages, reviews, and ratings)\n- Device information (device ID, OS, app version)\n\n2. HOW WE USE YOUR INFORMATION\nWe use your information to:\n- Provide professional cleaning services\n- Schedule and confirm your bookings\n- Process payments securely\n- Send service updates and notifications\n- Respond to your inquiries and support requests\n- Improve our service quality\n- Send promotional offers (with your consent)\n- Prevent fraud and ensure security\n- Comply with legal obligations\n\n3. DATA SECURITY\nWe implement industry-standard security measures to protect your personal data. All transactions are encrypted and secure. We encourage you to use strong passwords and keep your account information confidential.\n\n4. THIRD-PARTY SERVICES\nWe may share information with:\n- Payment processors (to process transactions securely)\n- Service partners (to deliver cleaning services)\n- Analytics providers (to improve our services)\nAll partners are bound by strict confidentiality agreements.\n\n5. YOUR RIGHTS\nYou have the right to:\n- Access your personal data\n- Request corrections to inaccurate information\n- Request deletion of your data\n- Opt out of promotional communications\n- Update your preferences anytime\n\n6. DATA STORAGE\nWe use secure local storage to remember your preferences and language settings. You can clear this data in your app settings anytime.\n\n7. UPDATES TO THIS POLICY\nWe may update this Privacy Policy periodically. You will be notified of any significant changes through the app.\n\n8. CONTACT US\nFor privacy concerns or questions, contact us:\nEmail: rosefieldcleaningservices@outlook.com\nPhone: +962 7 7017 8392\nWebsite: https://rosefieldcleaningservices.com/\n\nBy using Hatim Cleaners, you agree to our Privacy Policy.',
      // Review Input Hint
      'share_experience': 'Share your experience',
  };

  // Arabic Translations
  static const Map<String, String> _ar = {
    // Auth
    'login': 'تسجيل الدخول',
    'register': 'تسجيل جديد',
    'email': 'البريد الإلكتروني',
    'password': 'كلمة المرور',
    'confirm_password': 'تأكيد كلمة المرور',
    'forgot_password': 'هل نسيت كلمة المرور؟',
    'sign_up': 'إنشاء حساب',
    'already_have_account': 'هل لديك حساب بالفعل؟',
    'dont_have_account': 'ليس لديك حساب؟',
    'login_success': 'تم تسجيل الدخول بنجاح',
    'register_success': 'تم التسجيل بنجاح',
    'invalid_email': 'يرجى إدخال بريد إلكتروني صحيح',
    'password_mismatch': 'كلمات المرور غير متطابقة',
    'logout': 'تسجيل الخروج',
    'logout_confirm': 'هل أنت متأكد أنك تريد تسجيل الخروج؟',

    // Home
    'home': 'الرئيسية',
    'services': 'الخدمات',
    'featured': 'الخدمات المميزة',
    'all_services': 'جميع الخدمات',
    'categories': 'الفئات',

    // Services
    'service_details': 'تفاصيل الخدمة',
    'price': 'السعر',
    'duration': 'المدة',
    'description': 'الوصف',
    'book_now': 'احجز الآن',
    'add_to_cart': 'أضف إلى السلة',
    'minutes': 'دقيقة',

    // Booking
    'booking': 'الحجز',
    'select_date': 'اختر التاريخ',
    'select_time': 'اختر الوقت',
    'address': 'العنوان',
    'full_address': 'العنوان الكامل',
    'phone': 'الهاتف',
    'confirm_booking': 'تأكيد الحجز',
    'booking_confirmed': 'تم تأكيد الحجز!',

    // Order History
    'order_history': 'سجل الطلبات',
    'orders': 'الطلبات',
    'upcoming': 'القادمة',
    'completed': 'المكتملة',
    'cancelled': 'الملغاة',
    'no_orders': 'لا توجد طلبات حتى الآن',
    'order_date': 'تاريخ الطلب',
    'status': 'الحالة',

    // Profile
    'profile': 'الملف الشخصي',
    'edit_profile': 'تعديل الملف الشخصي',
    'change_password': 'تغيير كلمة المرور',
    'old_password': 'كلمة المرور القديمة',
    'new_password': 'كلمة المرور الجديدة',
    'language': 'اللغة',
    'settings': 'الإعدادات',
    'about': 'حول',
    'privacy_policy': 'سياسة الخصوصية',
    'request_delete_account': 'طلب حذف الحساب',
    'delete_account': 'حذف الحساب',
    'delete_account_confirm': 'هل أنت متأكد من رغبتك في طلب حذف الحساب؟ لا يمكن التراجع عن هذا الإجراء. ستتلقى تأكيداً عبر البريد الإلكتروني.',

    // Ratings & Reviews
    'ratings': 'التقييمات والتعليقات',
    'rate_service': 'قيّم هذه الخدمة',
    'your_review': 'تعليقك',
    'submit_review': 'إرسال التعليق',
    'rating': 'التقييم',
    'review_submitted': 'شكراً لتعليقك!',

    // Booking
    'contact_information': 'معلومات الاتصال',
    'additional_notes': 'ملاحظات إضافية',
    'notes_optional': 'ملاحظات (اختياري)',
    'special_requests': 'هل لديك طلبات خاصة؟',
    'selected': 'تم الاختيار',

    // Admin
    'admin_panel': 'لوحة التحكم',
    'manage_services': 'إدارة الخدمات',
    'manage_bookings': 'إدارة الحجوزات',
    'manage_users': 'إدارة المستخدمين',
    'add_service': 'إضافة خدمة',
    'edit_service': 'تعديل الخدمة',
    'delete_service': 'حذف الخدمة',

    // Common
    'save': 'حفظ',
    'cancel': 'إلغاء',
    'delete': 'حذف',
    'edit': 'تعديل',
    'back': 'رجوع',
    'next': 'التالي',
    'loading': 'جاري التحميل...',
    'error': 'خطأ',
    'success': 'نجح',
    'confirm': 'تأكيد',
    'name': 'الاسم',
    'required_field': 'هذا الحقل مطلوب',

    // Privacy Policy
    'privacy_policy_title': 'سياسة الخصوصية',
    'accept': 'أقبل',
    'decline': 'رفض',
    'privacy_policy_content': 'سياسة الخصوصية\n\nتاريخ السريان: ديسمبر 2024\n\nمرحباً بك في تطبيق حاتم كلينرز، مزود خدمات التنظيف المهنية الموثوقة. نحن ملتزمون بحماية خصوصيتك وضمان حصولك على تجربة إيجابية. تشرح سياسة الخصوصية هذه كيفية جمعنا واستخدامنا لبيانات حسابك عند استخدام تطبيقنا.\n\n1. المعلومات التي نجمعها\nنجمع المعلومات التي تقدمها مباشرة، بما فيها:\n- معلومات الحساب (الاسم، البريد الإلكتروني، رقم الهاتف، العنوان)\n- تفاصيل الحجوزات (نوع الخدمة، الموقع، التواريخ، الأوقات، الطلبات الخاصة)\n- معلومات الدفع (معالجة آمنة من خلال مزودي خدمات الطرف الثالث)\n- بيانات الاتصال (الرسائل والمراجعات والتقييمات)\n- معلومات الجهاز (معرّف الجهاز، نظام التشغيل، إصدار التطبيق)\n\n2. كيفية استخدام معلوماتك\nنستخدم معلوماتك لـ:\n- توفير خدمات التنظيف الاحترافية\n- جدولة وتأكيد حجوزاتك\n- معالجة الدفعات بأمان\n- إرسال تحديثات الخدمة والإخطارات\n- الرد على استفسارات دعم العملاء\n- تحسين جودة خدماتنا\n- إرسال العروض الترويجية (بموافقتك)\n- منع الاحتيال وضمان الأمان\n- الامتثال للالتزامات القانونية\n\n3. أمان البيانات\nنطبق تدابير أمان معيارية لحماية بيانتك الشخصية. جميع المعاملات مشفرة وآمنة. نشجعك على استخدام كلمات مرور قوية والحفاظ على سرية بيانات حسابك.\n\n4. خدمات الطرف الثالث\nقد نشارك المعلومات مع:\n- معالجات الدفع (لمعالجة المعاملات بأمان)\n- شركاء الخدمة (لتقديم خدمات التنظيف)\n- مزودي التحليلات (لتحسين خدماتنا)\nجميع الشركاء مقيدون باتفاقيات سرية صارمة.\n\n5. حقوقك\nلديك الحق في:\n- الوصول إلى بيانتك الشخصية\n- طلب تصحيح المعلومات غير الدقيقة\n- طلب حذف بيانتك\n- إلغاء الاشتراك من الاتصالات الترويجية\n- تحديث تفضيلاتك في أي وقت\n\n6. تخزين البيانات\nنستخدم التخزين المحلي الآمن لتذكر تفضيلاتك وإعدادات اللغة. يمكنك مسح هذه البيانات في إعدادات التطبيق في أي وقت.\n\n7. التحديثات على هذه السياسة\nقد نحدّث سياسة الخصوصية هذه بشكل دوري. سيتم إخطارك بأي تغييرات مهمة من خلال التطبيق.\n\n8. اتصل بنا\nللمخاوف المتعلقة بالخصوصية أو الأسئلة، تواصل معنا:\nالبريد الإلكتروني: rosefieldcleaningservices@outlook.com\nالهاتف: +962 7 7017 8392\nالموقع الإلكتروني: https://rosefieldcleaningservices.com/\n\nباستخدام تطبيق حاتم كلينرز، فإنك توافق على سياسة الخصوصية هذه.',
      // Review Input Hint
      'share_experience': 'شاركنا تجربتك',
  };
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    AppLocalizations appLocalizations = AppLocalizations(locale);
    await appLocalizations.load();
    return appLocalizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
