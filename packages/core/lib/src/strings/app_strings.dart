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
  static const connectedToStaging = 'متصل بنسخة التجربة (Staging)';
}

/// Shared actions and messages.
abstract final class CommonStrings {
  static const privacyPolicy = 'سياسة الخصوصية';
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
  static const payments = 'مراجعة الدفعات';
  static const balances = 'المتأخرات';
  static const finance = 'التكاليف والأرباح';
  static const guides = 'دليل المعتمر';
  static const offers = 'العروض';
  static const settings = 'الإعدادات';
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

abstract final class BookingStrings {
  static const title = 'العملاء';
  static const tripBookings = 'عملاء الرحلة';
  static const addCustomer = 'إضافة عميل';
  static const editBooking = 'تعديل بيانات الحجز';
  static const booking = 'الحجز';
  static const payer = 'اسم العميل (اللي بيدفع)';
  static const payerShort = 'العميل';
  static const payerPhone = 'موبايل العميل (للدخول على التطبيق)';
  static const phone = 'الموبايل';
  static const roomType = 'نوع الغرفة';
  static const pilgrimsCount = 'عدد المعتمرين';
  static const total = 'إجمالي المبلغ (جنيه)';
  static const totalShort = 'الإجمالي';
  static const totalHint = 'سعر الفرد × عدد المعتمرين، وتقدر تعدّله لو فيه خصم';
  static const suggestedTotal = 'المبلغ المقترح';
  static const useSuggested = 'استخدم المبلغ المقترح';
  static const paid = 'المدفوع';
  static const remaining = 'الباقي';
  static const paidNote = 'المدفوع والباقي بيتحسبوا تلقائياً من الدفعات المعتمدة';
  static const status = 'الحالة';
  static const statusActive = 'ساري';
  static const statusCancelled = 'ملغي';
  static const pilgrims = 'المعتمرين';
  static const addPilgrim = 'إضافة معتمر';
  static const removePilgrim = 'شيل المعتمر ده';
  static const pilgrimN = 'المعتمر';
  static const atLeastOnePilgrim = 'لازم معتمر واحد على الأقل';
  static const createBooking = 'حفظ الحجز وإصدار كود الدخول';
  static const created = 'تم حفظ الحجز';
  static const openTripFirst = 'احفظ الرحلة الأول عشان تضيف عملاء';
  static const documentsProgress = 'الأوراق';
  static const passportWarningShort = 'الجواز قرب يخلص';
  static const viewBooking = 'فتح الحجز';
  static const phoneChangedNewCode = 'رقم العميل اتغير — اعمل كود دخول جديد عشان يتربط بالرقم الجديد.';
  static const bookings = 'العملاء';
}

abstract final class PilgrimStrings {
  static const profile = 'ملف المعتمر';
  static const newPilgrim = 'معتمر جديد';
  static const personal = 'البيانات الشخصية';
  static const fullNameAr = 'الاسم بالعربي (زي البطاقة)';
  static const fullNameEn = 'الاسم بالإنجليزي (زي الجواز)';
  static const name = 'الاسم';
  static const gender = 'النوع';
  static const male = 'ذكر';
  static const female = 'أنثى';
  static const birthDate = 'تاريخ الميلاد';
  static const phone = 'موبايل المعتمر';
  static const nationalId = 'الرقم القومي';
  static const invalidNationalId = 'الرقم القومي ١٤ رقم';
  static const passport = 'جواز السفر';
  static const passportNumber = 'رقم الجواز';
  static const passportExpiry = 'تاريخ انتهاء الجواز';
  static const passportWarning = 'الجواز بينتهي قبل ٦ شهور من رجوع الرحلة — لازم يتجدد قبل التأشيرة';
  static const passportOk = 'الجواز صالح';
  static const photo = 'صورة المعتمر';
  static const emergency = 'رقم للطوارئ';
  static const emergencyName = 'اسم الشخص';
  static const emergencyPhone = 'رقمه';
  static const emergencyRelation = 'صلة القرابة';
  static const emergencyIncomplete = 'كمّل بيانات الطوارئ أو سيبها فاضية كلها';
  static const requiredDocuments = 'الأوراق المطلوبة';
  static const requiredDocumentsHint = 'اختار الأوراق المطلوبة من المعتمر ده (حسب السن والتجنيد…)';
  static const saveFirst = 'احفظ بيانات المعتمر الأول عشان ترفع الأوراق';
}

abstract final class DocumentStrings {
  static const title = 'الأوراق';
  static const statusMissing = 'ناقص';
  static const statusPending = 'تحت المراجعة';
  static const statusAccepted = 'مقبول';
  static const statusRejected = 'مرفوض';
  static const upload = 'رفع ملف';
  static const reupload = 'رفع ملف جديد';
  static const view = 'عرض';
  static const accept = 'قبول';
  static const reject = 'رفض';
  static const rejectTitle = 'سبب الرفض';
  static const rejectHint = 'اكتب السبب عشان المعتمر يعرف يصلّح إيه';
  static const rejectReason = 'السبب';
  static const uploadedByStaff = 'رفعه موظف';
  static const uploadedByPilgrim = 'رفعه المعتمر';
  static const visa = 'التأشيرة';
  static const visaPdfOnly = 'التأشيرة لازم تكون ملف PDF';
  static const uploadVisa = 'رفع التأشيرة (PDF)';
  static const fileTooBig = 'الملف كبير، الحد الأقصى ١٥ ميجا';
  static const wrongType = 'نوع الملف مش مسموح للورقة دي';
  static const noRequired = 'مفيش أوراق مطلوبة لسه — اختارها من فوق';
  static const accepts = 'الملفات المسموحة';
  static const image = 'صورة';
  static const pdf = 'PDF';
}

abstract final class AccessCodeStrings {
  static const title = 'كود الدخول للتطبيق';
  static const issue = 'إصدار كود';
  static const regenerate = 'كود جديد';
  static const revoke = 'إلغاء الكود';
  static const confirmRegenerate = 'الكود القديم هيبطل يشتغل وهيطلع كود جديد. تكمل؟';
  static const confirmRevoke = 'الكود هيبطل يشتغل ومحدش هيقدر يدخل بيه. تكمل؟';
  static const none = 'لسه مفيش كود';
  static const activeSince = 'الكود شغال من';
  static const revoked = 'الكود ملغي';
  static const boundTo = 'مربوط برقم';
  static const showOnceTitle = 'كود الدخول';
  static const showOnceNote = 'الكود ده بيظهر مرة واحدة بس. ابعته للعميل دلوقتي — لو ضاع اعمل كود جديد.';
  static const sendWhatsapp = 'ابعت على WhatsApp';
  static const copy = 'نسخ';
  static const copied = 'تم النسخ';
  static const phoneTaken = 'الرقم ده عليه كود شغال لحجز أو مشرف تاني. تنقل الكود للحساب ده؟ الكود القديم هيبطل.';
  static const issueFailedAfterSave = 'الحجز اتحفظ بس الكود متصدرش — اضغط "إصدار كود" من صفحة الحجز.';

  /// Prefilled WhatsApp message with the app link and the code.
  static String whatsappMessage({
    required String name,
    required String phone,
    required String code,
    required String appLink,
  }) =>
      'السلام عليكم يا $name،\n'
      'أهلاً بيك في كلاس وينجز للسياحة.\n'
      'حمّل التطبيق من هنا: $appLink\n'
      'وادخل برقم الموبايل: $phone\n'
      'وكود الدخول: $code\n'
      'متبعتش الكود لحد غيرك.';
}

abstract final class PaymentStrings {
  static const title = 'الدفعات';
  static const record = 'تسجيل دفعة';
  static const editTitle = 'تعديل الدفعة';
  static const amount = 'المبلغ (ج.م)';
  static const amountShort = 'المبلغ';
  static const paidAt = 'تاريخ الدفع';
  static const method = 'طريقة الدفع';
  static const methodCash = 'كاش';
  static const methodTransfer = 'تحويل';
  static const methodOther = 'أخرى';
  static const note = 'ملاحظة (اختياري)';
  static const receipt = 'صورة الإيصال';
  static const chooseReceipt = 'اختار صورة الإيصال';
  static const changeReceipt = 'غيّر الصورة';
  static const receiptRequired = 'لازم صورة الإيصال';
  static const viewReceipt = 'الإيصال';
  static const imageTooBig = 'الصورة أكبر من 10 ميجا';
  static const statusPending = 'مستنية المراجعة';
  static const statusApproved = 'معتمدة';
  static const statusRejected = 'مرفوضة';
  static const approve = 'اعتماد';
  static const reject = 'رفض';
  static const rejectTitle = 'رفض الدفعة';
  static const rejectHint = 'اكتب السبب عشان السيلز يعرف يصلّحه';
  static const rejectReason = 'سبب الرفض';
  static const recordedNote = 'الدفعة هتفضل مستنية لحد ما المحاسب يراجعها';
  static const none = 'مفيش دفعات لسه';
  static const deleteConfirm = 'تمسح الدفعة دي؟ لو كانت معتمدة المدفوع هيتحسب من جديد.';
  static const queueTitle = 'دفعات مستنية المراجعة';
  static const queueEmpty = 'مفيش دفعات مستنية — كله اتراجع';
  static const booking = 'الحجز';
  static const trip = 'الرحلة';
  static const recordedBy = 'سجّلها';
  static const pendingCount = 'مستنية';
  static const overpaid = 'مدفوع زيادة';
}

abstract final class BalanceStrings {
  static const title = 'المتأخرات';
  static const allTrips = 'كل الرحلات';
  static const trip = 'الرحلة';
  static const payer = 'صاحب الحجز';
  static const total = 'الإجمالي';
  static const paid = 'المدفوع';
  static const remaining = 'الباقي';
  static const bookingsCount = 'عدد الحجوزات';
  static const totalRemaining = 'إجمالي الباقي';
  static const empty = 'مفيش متأخرات — كل الحجوزات خالصة';
  static const tripTotal = 'إجمالي الرحلة';
}

abstract final class FinanceStrings {
  static const title = 'التكاليف والأرباح';
  static const costs = 'تكاليف الرحلة';
  static const flightPerPerson = 'الطيران للفرد';
  static const hotelPerPerson = 'الفندق للفرد';
  static const visaPerPerson = 'التأشيرة للفرد';
  static const mealsPerPerson = 'الوجبات للفرد';
  static const transportTotal = 'المواصلات (إجمالي)';
  static const supervisorTotal = 'المشرفين (إجمالي)';
  static const other = 'تكاليف تانية';
  static const otherLabel = 'البند';
  static const otherAmount = 'المبلغ';
  static const addOther = 'إضافة بند';
  static const costsNote = 'كل المبالغ بالجنيه المصري. التكاليف الإجمالية بتتقسم على عدد الأفراد.';
  static const profit = 'الربح';
  static const profitByRoom = 'الربح حسب نوع الغرفة';
  static const people = 'الأفراد';
  static const price = 'سعر البيع';
  static const costPerPerson = 'التكلفة للفرد';
  static const profitPerPerson = 'ربح الفرد';
  static const revenue = 'المبيعات';
  static const cost = 'التكلفة';
  static const totals = 'الإجمالي';
  static const collected = 'المحصّل';
  static const outstanding = 'المتأخرات';
  static const totalCost = 'إجمالي التكلفة';
  static const sharedPerPerson = 'نصيب الفرد من التكاليف الإجمالية';
  static const avgProfitPerPerson = 'متوسط ربح الفرد';
  static const projectionNote = 'لسه مفيش حجوزات: التكاليف الإجمالية متقسمة على عدد المقاعد كتقدير';
  static const noCosts = 'لسه متسجلتش تكاليف للرحلة دي';
  static const allTripsTitle = 'أرباح الرحلات';
  static const trip = 'الرحلة';
  static const saved = 'التكاليف اتحفظت';
  static const loss = 'خسارة';
}

/// Shared by guide items and offers (M5).
abstract final class ContentStrings {
  static const published = 'منشور';
  static const draft = 'مسودة — مش ظاهر في التطبيق';
  static const publishLabel = 'نشر في التطبيق';
  static const publishHint = 'لما يكون منشور بيظهر لكل الناس في التطبيق فوراً';
  static const order = 'الترتيب (الأصغر يظهر الأول)';
  static const orderShort = 'الترتيب';
  static const title = 'العنوان';
  static const image = 'الصورة';
  static const removeImage = 'شيل الصورة';
  static const confirmDelete = 'هيتمسح نهائياً من التطبيق ومن لوحة التحكم. تكمل؟';
  static const imageTooBig = 'الصورة كبيرة، الحد الأقصى ١٠ ميجا';
  static const fileTooBig = 'الملف كبير، الحد الأقصى ١٥ ميجا';
}

abstract final class GuideStrings {
  static const title = 'دليل المعتمر';
  static const add = 'إضافة موضوع';
  static const edit = 'تعديل موضوع';
  static const cover = 'صورة الغلاف';
  static const contentType = 'نوع المحتوى';
  static const typeImages = 'صور';
  static const typePdf = 'ملف PDF واحد';
  static const images = 'الصور (بالترتيب)';
  static const addImages = 'إضافة صور';
  static const pdf = 'ملف PDF';
  static const choosePdf = 'اختار ملف PDF';
  static const replacePdf = 'غيّر الملف';
  static const openFile = 'فتح';
  static const moveUp = 'لفوق';
  static const moveDown = 'لتحت';
  static const remove = 'شيل';
  static const noFiles = 'لسه مفيش ملفات';
  static const needFilesToPublish = 'لازم تضيف صور أو ملف PDF قبل النشر';
  static const switchTypeWarning = 'تغيير النوع هيشيل الملفات الحالية. تكمل؟';
  static const filesCount = 'عدد الملفات';
}

abstract final class OfferStrings {
  static const title = 'العروض';
  static const add = 'إضافة عرض';
  static const edit = 'تعديل عرض';
  static const body = 'تفاصيل العرض';
  static const linkedTrip = 'رحلة مرتبطة';
  static const noTrip = 'بدون رحلة';
  static const validUntil = 'العرض سارِ لحد';
  static const noExpiry = 'بدون تاريخ انتهاء';
  static const clearExpiry = 'شيل التاريخ';
  static const expired = 'انتهى';
  static const validTill = 'لحد';
}

abstract final class SettingsStrings {
  static const title = 'الإعدادات';
  static const contactSection = 'التواصل';
  static const salesWhatsapp = 'رقم واتساب المبيعات';
  static const salesWhatsappHint = 'زرار "اسأل على واتساب" في التطبيق بيفتح الرقم ده';
  static const emergencySection = 'أرقام الطوارئ';
  static const embassyPhone = 'رقم السفارة / القنصلية';
  static const ambulancePhone = 'رقم الإسعاف';
  static const certificateSection = 'نص شهادة العمرة';
  static const certificateTitle = 'عنوان الشهادة';
  static const certificateBody = 'نص الشهادة';
  static const certificateHint =
      'الاسم بيتكتب كبير فوق النص. تقدر تكتب {name} مكان اسم المعتمر و {trip} مكان اسم الرحلة، ولو سبت النص فاضي هنستخدم نص جاهز.';
  static const invalidDialable = 'اكتب رقم صحيح (أرقام بس، ممكن يبدأ بـ +)';
  static const ownerOnly = 'صاحب الشركة بس اللي يقدر يعدّل الإعدادات';
}

// ---------------------------------------------------------------- mobile app

/// Mobile tab bars (CLAUDE.md: guest, pilgrim and supervisor tabs).
abstract final class MobileTabStrings {
  // Guest
  static const trips = 'الرحلات';
  static const offers = 'العروض';
  static const guide = 'دليلك';
  static const login = 'دخول';
  // Pilgrim
  static const home = 'الرئيسية';
  static const myTrip = 'رحلتي';
  static const myDocuments = 'أوراقي';
  static const account = 'حسابي';
  // Supervisor
  static const gatherings = 'التجمعات';
  static const group = 'الفوج';
  static const trip = 'الرحلة';
}

abstract final class GuestStrings {
  static const tripsTitle = 'رحلاتنا';
  static const noTrips = 'مفيش رحلات متاحة دلوقتي. كلّمنا على واتساب ونبلغك بأول رحلة.';
  static const noOffers = 'مفيش عروض دلوقتي';
  static const noGuides = 'الدليل لسه بيتجهز';
  static const loadFailed = 'مقدرناش نحمّل البيانات. اتأكد من الإنترنت وحاول تاني.';
  static const retry = 'حاول تاني';
  static const tripDetails = 'تفاصيل الرحلة';
  static const pricesTitle = 'الأسعار للفرد';
  static const startsFrom = 'تبدأ من';
  static const perPerson = 'للفرد';
  static const quadRoom = 'غرفة رباعية';
  static const tripleRoom = 'غرفة ثلاثية';
  static const doubleRoom = 'غرفة ثنائية';
  static const travel = 'السفر';
  static const returnDate = 'العودة';
  static const flightsTitle = 'الطيران';
  static const hotelsTitle = 'الفنادق';
  static const programTitle = 'برنامج الرحلة';
  static const nights = 'ليالي';
  static const nightsLabel = 'عدد الليالي';
  static const duration = 'المدة';
  static const days = 'يوم';
  static const outbound = 'الذهاب';
  static const returnFlight = 'العودة';
  static const askWhatsapp = 'استفسر على WhatsApp';
  static const askWhatsappGeneral = 'اسألنا على WhatsApp';
  static const whatsappUnavailable = 'رقم الواتساب مش متاح دلوقتي، حاول بعد شوية.';
  static const whatsappFailed = 'مقدرناش نفتح واتساب. اتأكد إنه متسطب على الموبايل.';
  static const viewTrip = 'تفاصيل الرحلة';
  static const offerValidUntil = 'العرض سارِ لحد';
  static const openGuide = 'افتح';
  static const guidePages = 'صفحة';
  static const fileFailed = 'مقدرناش نفتح الملف. اتأكد من الإنترنت وحاول تاني.';
  static const haveBooking = 'حاجز معانا؟';
  static const loginHint = 'ادخل برقم موبايلك وكود الدخول اللي بعتناه لك عشان تشوف حجزك ورحلتك.';

  /// Prefilled WhatsApp text for a trip inquiry.
  static String whatsappTripMessage(String tripName) => 'السلام عليكم، عايز أستفسر عن رحلة "$tripName".';

  /// Prefilled WhatsApp text for an offer inquiry.
  static String whatsappOfferMessage(String offerTitle) => 'السلام عليكم، عايز أستفسر عن عرض "$offerTitle".';

  static const whatsappGeneralMessage = 'السلام عليكم، عايز أستفسر عن رحلات العمرة.';
}

abstract final class LoginStrings {
  static const title = 'تسجيل الدخول';
  static const intro = 'اكتب رقم الموبايل اللي حجزت بيه والكود اللي وصلك من الشركة على واتساب.';
  static const phone = 'رقم الموبايل';
  static const phoneHint = '01xxxxxxxxx';
  static const code = 'كود الدخول';
  static const codeHint = 'مثلاً: ABC234';
  static const submit = 'دخول';
  static const signingIn = 'جاري الدخول…';
  static const noCode = 'معندكش كود؟ كلّمنا على WhatsApp';
  static const invalidPhone = 'اكتب رقم موبايل صحيح، مثلاً 01012345678';
  static const invalidCode = 'الكود ٦ حروف وأرقام، اكتبه زي ما وصلك بالظبط';
  static const wrongCode = 'رقم الموبايل أو الكود غلط. راجعهم وحاول تاني.';
  static String attemptsLeft(int n) =>
      n == 1 ? 'فاضل لك محاولة واحدة، وبعدها الدخول هيتقفل ربع ساعة.' : 'فاضل لك $n محاولات.';
  static String locked(int minutes) =>
      'محاولات غلط كتير. الدخول مقفول لمدة $minutes دقيقة، حاول تاني بعدها أو كلّم الشركة.';
  static const revoked = 'الكود ده اتلغى. اطلب كود جديد من الشركة.';
  static const inactive = 'الحساب ده متوقف. كلّم الشركة.';
  static const offline = 'مفيش إنترنت. اتأكد من الاتصال وحاول تاني.';
  static const failed = 'حصلت مشكلة في الدخول، حاول تاني.';
  static const logout = 'تسجيل الخروج';
  static const confirmLogout = 'هتخرج من حسابك. تقدر تدخل تاني بنفس الرقم والكود. تكمل؟';
}

abstract final class UpdateStrings {
  static const title = 'تحديث مطلوب';
  static const optionalTitle = 'في تحديث جديد';
  static const defaultMessage = 'في نسخة جديدة من التطبيق، حدّثه عشان تستمتع بكل المميزات.';
  static const update = 'حدّث التطبيق';
  static const later = 'بعدين';
  static const storeMissing = 'دوّر على "كلاس وينجز" في المتجر وحدّث التطبيق.';
  static const currentVersion = 'نسختك الحالية';
}

/// Pilgrim mode of the mobile app (M7).
abstract final class PilgrimModeStrings {
  // Home
  static String greeting(String name) => 'أهلاً يا $name';
  static const greetingNoName = 'أهلاً بيك يا ضيف الرحمن';
  static String daysToGo(int n) => switch (n) {
    0 => 'السفر النهارده',
    1 => 'السفر بكرة',
    2 => 'باقي يومين على السفر',
    _ => 'باقي $n يوم على السفر',
  };
  static String dayOfTrip(int day, int total) => 'اليوم $day من $total';
  static const tripEnded = 'الرحلة خلصت — تقبّل الله منا ومنكم';
  static const nextStep = 'الخطوة الجاية';
  static String docsNeeded(int n) => n == 1 ? 'فاضل ورقة واحدة لازم ترفعها' : 'فاضل $n ورق لازم ترفعهم';
  static const docsNeededBody = 'ارفعها من أوراقي عشان نلحق نطلّع التأشيرة.';
  static const openDocuments = 'افتح أوراقي';
  static String remainingToPay(String amount) => 'باقي عليك $amount';
  static const remainingBody = 'ادفع الباقي في مكتب الشركة أو بالتحويل، والدفعة هتظهر هنا بعد ما تتأكد.';
  static const openPayments = 'شوف المدفوعات';
  static const visaPending = 'التأشيرة لسه بتتجهز';
  static const visaPendingBody = 'أول ما تجهز هيوصلك إشعار، وهتلاقيها في أوراقي.';
  static const visaReady = 'التأشيرة جاهزة';
  static const visaReadyBody = 'افتحها من أوراقي واحفظها على الموبايل.';
  static const airportTitle = 'التجمع في المطار';
  static String airportBody(String time, String place) =>
      place.isEmpty ? 'ميعاد الطيارة: $time' : 'ميعاد الطيارة: $time\nمكان التجمع: $place';
  static const allReady = 'كله جاهز';
  static const allReadyBody = 'كل حاجة تمام. المشرف هيتواصل معاك قبل السفر.';
  static String today(String title) => 'النهارده: $title';
  static const todayFallback = 'رحلة مباركة';
  static const todayFallbackBody = 'لو احتجت أي حاجة كلّم المشرف من تحت.';
  static const welcomeBack = 'حمدالله على السلامة';
  static const welcomeBackBody = 'نتمنى تكون الرحلة عجبتك. ذكرياتك والشهادة هتلاقيهم في حسابي.';
  static const supervisors = 'المشرفين';
  static const primarySupervisor = 'المشرف';
  static const backupSupervisor = 'المشرف الاحتياطي';
  static const noSupervisor = 'المشرف هيتحدد قريباً.';
  static const saudiNumber = 'الرقم السعودي';
  static const egyptNumber = 'الرقم المصري';
  static const call = 'اتصال';
  static const whatsapp = 'واتساب';
  static const emergency = 'طوارئ';
  static const emergencyHint = 'لو في مشكلة أو تهت';
  static const offers = 'عروضنا';
  static const loadFailed = 'مقدرناش نحمّل بيانات حجزك. اتأكد من الإنترنت وحاول تاني.';
  static const bookingMissing = 'مش لاقيين حجزك. كلّم الشركة.';

  // Emergency
  static const emergencyTitle = 'الطوارئ';
  static const sos = 'كلّم المشرف حالاً';
  static const sosHint = 'اتصال مباشر بالمشرف';
  static const sosUnavailable = 'رقم المشرف مش متاح. كلّم الشركة أو الإسعاف.';
  static const embassy = 'السفارة المصرية';
  static const ambulance = 'الإسعاف';
  static const numberMissing = 'الرقم ده مش متاح لسه.';
  static const myHotel = 'الفندق بتاعي';
  static const showToDriver = 'ورّي الكارت ده لأي حد لو تهت';
  static const noHotel = 'بيانات الفندق لسه مش متاحة.';
  static const callFailed = 'مقدرناش نفتح الاتصال.';

  // Trip
  static const openMap = 'افتح في الخريطة';
  static const shareLocation = 'ابعت اللوكيشن';
  static const mapFailed = 'مقدرناش نفتح الخريطة.';
  static const terminal = 'الصالة';
  static const arriveAt = 'الوصول';
  static const album = 'ألبوم الرحلة';
  static const albumEmpty = 'الصور هتظهر هنا أول ما المشرف يرفعها.';
  static const noTripDetails = 'تفاصيل الرحلة هتظهر هنا قريباً.';
  static String hotelShare(String name, String address, String link) =>
      [name, if (address.isNotEmpty) address, link].join('\n');

  // Documents
  static const documentsTitle = 'أوراقي';
  static const allDocsDone = 'كل الأوراق المطلوبة اترفعت';
  static const visaNotYet = 'لسه ماوصلتش';
  static const openVisa = 'افتح التأشيرة';
  static const upload = 'ارفع الورقة';
  static const reupload = 'ارفع تاني';
  static const uploading = 'جاري الرفع…';
  static const uploaded = 'اترفعت، وهتتراجع قريباً.';
  static const uploadFailed = 'الرفع منجحش. اتأكد من الإنترنت وحاول تاني.';
  static const chooseSource = 'هترفع الورقة منين؟';
  static const camera = 'صوّر بالكاميرا';
  static const gallery = 'اختار من الصور';
  static const files = 'اختار ملف';
  static const rejectedBecause = 'السبب';
  static const fileTooBig = 'الملف أكبر من ١٥ ميجا';
  static const wrongType = 'نوع الملف مش مسموح للورقة دي';
  static const noPilgrims = 'مفيش معتمرين في الحجز لسه.';

  // Visa
  static const visaTitle = 'التأشيرة';
  static const saveToPhone = 'احفظ على الموبايل';
  static const share = 'مشاركة';
  static const saved = 'اتحفظت';
  static const visaOffline = 'التأشيرة لسه ما اتحملتش على الموبايل. افتحها مرة وإنت على الإنترنت.';

  // Account
  static const accountTitle = 'حسابي';
  static const myData = 'بياناتي';
  static const payments = 'المدفوعات';
  static const memories = 'ذكرياتي';
  static const certificate = 'شهادة العمرة';
  static const afterTrip = 'بعد الرحلة';
  static const memoriesAfterTrip = 'ذكرياتك من الرحلة هتظهر هنا بعد ما ترجعوا بالسلامة.';
  static const certificateNotReady = 'الشهادة هتجهز أول ما الشركة تقفل الرحلة.';
  static const openCertificate = 'افتح الشهادة';
  static String certificateFor(String name) => 'شهادة $name';
  static const shareCertificate = 'ابعت الشهادة';
  static const certificateFailed = 'مقدرناش نجهّز صورة الشهادة. حاول تاني.';
  static const familyLink = 'رابط العيلة';
  static const familyLinkHint = 'ابعته لأهلك يتابعوا محطات الرحلة';
  static String familyShare(String tripName, String link) =>
      'تابعوا رحلتي "$tripName" مع كلاس وينجز من الرابط ده:\n$link';
  static const passportExpiresSoon = 'الجواز بينتهي قبل ٦ شهور من رجوع الرحلة — كلّم الشركة';
  static const emergencyContact = 'رقم الطوارئ';
  static const total = 'الإجمالي';
  static const paid = 'المدفوع';
  static const remaining = 'الباقي';
  static const history = 'الدفعات';
  static const noPayments = 'مفيش دفعات مسجلة لسه';
  static const receipt = 'الإيصال';
  static const paymentPending = 'تحت المراجعة';
  static const paymentApproved = 'اتأكدت';
  static const paymentRejected = 'مرفوضة';

  // Photos
  static String photoOf(int i, int n) => '$i من $n';
}

/// Supervisor mode of the mobile app (M8).
abstract final class SupervisorModeStrings {
  // Trips
  static const noTrip = 'مفيش رحلة متسجلة باسمك لسه. كلّم الشركة.';
  static const loadFailed = 'مقدرناش نحمّل بيانات الرحلة. اتأكد من الإنترنت وحاول تاني.';
  static const myTrips = 'رحلاتي';
  static const currentTrip = 'الرحلة الحالية';
  static const chooseTrip = 'اختار الرحلة';

  // Gatherings list
  static const gatheringsTitle = 'التجمعات';
  static const newGathering = 'تجمع جديد';
  static const noGatherings = 'مفيش تجمعات لسه. اعمل أول تجمع من الزرار اللي فوق.';
  static const open = 'مفتوح';
  static const closed = 'خلص';
  static String presentOf(int present, int total) => 'موجود $present من $total';

  // New gathering
  static const type = 'نوع التجمع';
  static const title = 'العنوان';
  static const titleHint = 'مثلاً: زيارة جبل أحد';
  static const time = 'الميعاد';
  static const place = 'المكان';
  static const placeHint = 'مثلاً: قدام باب الفندق';
  static const create = 'اعمل التجمع وبلّغ الفوج';
  static const typeVisit = 'زيارة';
  static const typeBus = 'أتوبيس';
  static const typeAirport = 'مطار';
  static const typeHotelReturn = 'رجوع للفندق';
  static const typeOther = 'تاني';

  // Attendance
  static const search = 'دوّر بالاسم';
  static const absentOnly = 'الغايبين بس';
  static const everyone = 'الكل';
  static const present = 'موجود';
  static const absent = 'غايب';
  static const excused = 'معتذر';
  static const notMarked = 'لسه';
  static const markExcused = 'معتذر';
  static const tapHint = 'دوس على الاسم لما الشخص يوصل، ودوس تاني لو غلطت';
  static String excusedCount(int n) => 'معتذر $n';
  static const noMatch = 'مفيش حد بالاسم ده';
  static const nobodyAbsent = 'الكل موجود — الحمد لله';
  static const noPilgrims = 'مفيش معتمرين في الرحلة لسه.';
  static const close = 'إنهاء التجمع';
  static String confirmClose(int missing) => missing == 0
      ? 'الكل موجود. ننهي التجمع؟'
      : '$missing لسه ماوصلوش وهيتسجلوا غايبين. ننهي التجمع؟';
  static const closedDone = 'التجمع خلص.';
  static const closeNeedsInternet = 'إنهاء التجمع محتاج إنترنت. الحضور اللي سجلته محفوظ، جرّب تاني لما النت يرجع.';
  static const closeFailed = 'مقدرناش ننهي التجمع. حاول تاني.';
  static const gatheringClosed = 'التجمع ده خلص';
  static const noPhone = 'مفيش رقم';

  // Group
  static const groupTitle = 'الفوج';
  static String pilgrimsCount(int n) => '$n معتمر';
  static const phone = 'الموبايل';
  static const emergencyContact = 'رقم الطوارئ';
  static const passport = 'الجواز';

  // Trip tab
  static const tripTitle = 'الرحلة';
  static const milestones = 'محطات الرحلة';
  static const milestonesHint = 'كل محطة بتوصل إشعار للفوج وبتظهر لأهاليهم';
  static String confirmMilestone(String label) => 'هنبلّغ الفوج وأهاليهم: «$label». متأكد؟';
  static const milestoneDone = 'اتسجلت';
  static const customMilestone = 'محطة تانية';
  static const customHint = 'اكتب المحطة، مثلاً: وصلنا المزارات';
  static const send = 'ابعت';
  static const undoMilestone = 'امسح المحطة';
  static String confirmUndo(String label) => 'هنمسح «$label» من المحطات. الإشعار اللي اتبعت مش هيترجع. تكمل؟';
  static const album = 'ألبوم الرحلة';
  static const addPhotos = 'ضيف صور';
  static const takePhoto = 'صوّر';
  static const pickPhotos = 'اختار من الصور';
  static String uploadingPhotos(int done, int total) => 'جاري رفع الصور $done من $total';
  static const photosUploaded = 'الصور اترفعت للألبوم.';
  static const uploadFailed = 'الرفع منجحش. اتأكد من الإنترنت وحاول تاني.';
  static const broadcast = 'رسالة للفوج';
  static const broadcastHint = 'اكتب الرسالة اللي هتوصل إشعار لكل الفوج';
  static const broadcastSend = 'ابعت للفوج';
  static const broadcastEmpty = 'اكتب الرسالة الأول';
  static const confirmBroadcast = 'الرسالة هتوصل لكل الفوج. نبعتها؟';
  static const broadcastSent = 'الرسالة اتبعتت.';
  static const broadcastFailed = 'الرسالة متبعتتش. حاول تاني.';
  static const broadcastNeedsInternet = 'إرسال الرسالة محتاج إنترنت. جرّب تاني لما النت يرجع.';

  // Account
  static const accountTitle = 'حسابي';
  static const role = 'مشرف';
}

/// Arabic milestone labels, in the order a trip goes through them.
abstract final class MilestoneStrings {
  static const airport = 'في المطار';
  static const arrivedJeddah = 'وصلنا جدة';
  static const hotelMakkah = 'وصلنا فندق مكة';
  static const umrahDone = 'خلصنا العمرة';
  static const toMadinah = 'في الطريق للمدينة';
  static const hotelMadinah = 'وصلنا فندق المدينة';
  static const returnHome = 'راجعين مصر';
}

/// The Umrah certificate (M9). The body may use {name} and {trip}.
abstract final class CertificateStrings {
  static const wordmark = 'كلاس وينجز للسياحة';
  static const wordmarkEn = 'CLASS WINGS TRAVEL';
  static const defaultTitle = 'شهادة إتمام العمرة';
  static const defaultBodyMale =
      'تشهد شركة كلاس وينجز للسياحة بأن المعتمر {name} قد أتمّ مناسك العمرة ضمن رحلة {trip}. تقبّل الله منّا ومنكم صالح الأعمال.';
  static const defaultBodyFemale =
      'تشهد شركة كلاس وينجز للسياحة بأن المعتمرة {name} قد أتمّت مناسك العمرة ضمن رحلة {trip}. تقبّل الله منّا ومنكم صالح الأعمال.';
  static String dateLine(String date) => 'بتاريخ $date';
}
