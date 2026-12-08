/// Every UI string lives here (Arabic only). Do not hard-code text in widgets.
abstract final class AppStrings {
  static const companyName = 'كلاس وينجز للسياحة';
  static const companyNameShort = 'كلاس وينجز';

  static const mobileAppTitle = 'كلاس وينجز';
  static const dashboardTitle = 'لوحة تحكم كلاس وينجز';

  static const welcome = 'أهلاً بيك في كلاس وينجز';
  static const welcomeSubtitle = 'رحلات عمرة بكل راحة واهتمام';
  static const dashboardWelcome = 'أهلاً بيك في لوحة التحكم';
  static const dashboardWelcomeSubtitle = 'إدارة الرحلات والمعتمرين والحجوزات';

  static const comingSoon = 'قريباً';
  static const connectedToEmulators = 'متصل بالمحاكي المحلي';
  static const connectedToFirebase = 'متصل بـ Firebase';
}

/// Shared actions and messages.
abstract final class CommonStrings {
  static const save = 'حفظ';
  static const cancel = 'إلغاء';
  static const confirm = 'تأكيد';
  static const add = 'إضافة';
  static const edit = 'تعديل';
  static const delete = 'حذف';
  static const back = 'رجوع';
  static const close = 'إغلاق';
  static const loading = 'جاري التحميل…';
  static const saving = 'جاري الحفظ…';
  static const saved = 'تم الحفظ';
  static const required = 'الخانة دي مطلوبة';
  static const invalidNumber = 'اكتب رقم صحيح';
  static const invalidTime = 'اكتب الوقت بالشكل ١٤:٣٠';
  static const timeHint = 'الوقت (٢٤ ساعة)';
  static const invalidPhone = 'رقم الموبايل غير صحيح';
  static const genericError = 'حصلت مشكلة، حاول تاني';
  static const noPermission = 'مش مسموح لك تعمل العملية دي';
  static const empty = 'مفيش بيانات لسه';
  static const readOnly = 'عرض فقط';
  static const yes = 'نعم';
  static const no = 'لا';
  static const active = 'نشط';
  static const inactive = 'متوقف';
  static const optional = '(اختياري)';
  static const choosePhoto = 'اختار صورة';
  static const changePhoto = 'غيّر الصورة';
  static const notSet = 'غير محدد';
}

abstract final class AuthStrings {
  static const loginTitle = 'تسجيل الدخول';
  static const email = 'الإيميل';
  static const password = 'كلمة السر';
  static const login = 'دخول';
  static const logout = 'تسجيل الخروج';
  static const wrongCredentials = 'الإيميل أو كلمة السر غلط';
  static const accountDisabled = 'الحساب ده متوقف، كلّم صاحب الشركة';
  static const tooManyAttempts = 'محاولات كتير، استنى شوية وحاول تاني';
  static const notStaff = 'الحساب ده مش مسموح له يدخل لوحة التحكم';
}

abstract final class RoleStrings {
  static const owner = 'صاحب الشركة';
  static const accountant = 'محاسب';
  static const sales = 'مبيعات';
  static const supervisor = 'مشرف';
  static const pilgrim = 'معتمر';
}

abstract final class NavStrings {
  static const trips = 'الرحلات';
  static const supervisors = 'المشرفين';
  static const staff = 'الموظفين';
}

abstract final class StaffStrings {
  static const title = 'الموظفين';
  static const addStaff = 'إضافة موظف';
  static const name = 'الاسم';
  static const role = 'الوظيفة';
  static const initialPassword = 'كلمة سر مبدئية (8 حروف على الأقل)';
  static const passwordTooShort = 'كلمة السر لازم 8 حروف على الأقل';
  static const invalidEmail = 'الإيميل غير صحيح';
  static const created = 'تم إضافة الموظف';
  static const disable = 'إيقاف الحساب';
  static const enable = 'تفعيل الحساب';
  static const confirmDisable = 'متأكد إنك عايز توقف حساب الموظف ده؟ هيتسجل خروجه من كل الأجهزة.';
  static const you = '(انت)';
}

abstract final class SupervisorStrings {
  static const title = 'المشرفين';
  static const addSupervisor = 'إضافة مشرف';
  static const editSupervisor = 'تعديل بيانات المشرف';
  static const name = 'اسم المشرف';
  static const egyptPhone = 'رقم مصر';
  static const saudiPhone = 'رقم السعودية';
  static const whatsappOn = 'رقم الواتساب';
  static const whatsappEgypt = 'رقم مصر';
  static const whatsappSaudi = 'رقم السعودية';
  static const whatsappLabel = 'واتساب';
  static const activeLabel = 'المشرف نشط';
  static const photo = 'صورة المشرف';
  static const saudiRequiredForWhatsapp = 'اكتب رقم السعودية أو اختار واتساب على رقم مصر';
}

abstract final class TripStrings {
  static const title = 'الرحلات';
  static const newTrip = 'رحلة جديدة';
  static const editTrip = 'تعديل الرحلة';
  static const all = 'الكل';
  static const statusDraft = 'مسودة';
  static const statusPublished = 'منشورة';
  static const statusOngoing = 'جارية';
  static const statusCompleted = 'منتهية';
  static const typeUmrah = 'عمرة';
  static const typeHajj = 'حج';

  static const basics = 'البيانات الأساسية';
  static const name = 'اسم الرحلة';
  static const type = 'النوع';
  static const seats = 'عدد المقاعد';
  static const startDate = 'تاريخ السفر';
  static const endDate = 'تاريخ العودة';
  static const description = 'وصف الرحلة';
  static const assemblyPoint = 'مكان التجمع في المطار';
  static const cover = 'صورة الغلاف';
  static const status = 'الحالة';
  static const from = 'من';
  static const to = 'إلى';

  static const prices = 'الأسعار للفرد (جنيه)';
  static const quad = 'رباعي';
  static const triple = 'ثلاثي';
  static const double = 'ثنائي';

  static const supervisors = 'المشرفين';
  static const primarySupervisor = 'المشرف الأساسي';
  static const backupSupervisor = 'المشرف الاحتياطي';
  static const chooseSupervisor = 'اختار مشرف';
  static const noBackup = 'بدون مشرف احتياطي';
  static const sameSupervisor = 'المشرف الاحتياطي لازم يكون غير الأساسي';

  static const flights = 'الطيران';
  static const addFlight = 'إضافة رحلة طيران';
  static const outbound = 'ذهاب';
  static const returnFlight = 'عودة';
  static const airline = 'شركة الطيران';
  static const flightNumber = 'رقم الرحلة';
  static const fromAirport = 'مطار القيام';
  static const toAirport = 'مطار الوصول';
  static const terminal = 'الصالة';
  static const departAt = 'موعد القيام';
  static const arriveAt = 'موعد الوصول';

  static const hotels = 'الفنادق';
  static const addHotel = 'إضافة فندق';
  static const hotelCity = 'مكان الفندق';
  static const hotel = 'فندق';
  static const makkah = 'مكة';
  static const madinah = 'المدينة';
  static const hotelName = 'اسم الفندق';
  static const addressAr = 'العنوان بالعربي';
  static const lat = 'خط العرض (lat)';
  static const lng = 'خط الطول (lng)';
  static const checkIn = 'الدخول';
  static const checkOut = 'الخروج';
  static const mapsUrl = 'رابط الخريطة';
  static const previewMap = 'معاينة على الخريطة';
  static const invalidCoordinate = 'إحداثي غير صحيح';

  static const program = 'البرنامج اليومي';
  static const addDay = 'إضافة يوم';
  static const day = 'اليوم';
  static const dayTitle = 'العنوان';
  static const dayDetails = 'التفاصيل';

  static const publish = 'نشر الرحلة';
  static const start = 'بدء الرحلة';
  static const complete = 'إنهاء الرحلة';
  static const confirmPublish = 'الرحلة هتظهر لكل الناس في التطبيق. تكمل؟';
  static const confirmStart = 'هتتحول الرحلة لجارية. تكمل؟';
  static const confirmComplete = 'هتتحول الرحلة لمنتهية والشهادات هتبقى جاهزة للمعتمرين. تكمل؟';
  static const endBeforeStart = 'تاريخ العودة لازم يكون بعد تاريخ السفر';
  static const removeItem = 'حذف';
  static const saveFirst = 'احفظ الرحلة الأول';
}
