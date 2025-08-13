abstract class AuthStrings {
  // Existing strings
  static const userName = "اسم المستخدم";
  static const firstName = "اسم المستخدم";
  static const fatherName = "اسم الأب";
  static const lastName = "الاسم الأخير";
  static const email = "البريد الالكتروني";
  static const phoneNumber = "رقم الهاتف";
  static const password = "كلمة المرور";
  static const login = "تسجيل الدخول";
  static const signUp = "إنشاء حساب";
  static const doNotHaveAccount = "ليس لديك حساب؟";
  static const haveAccount = "لديك حساب مسبقا؟";

  // Phone number validation errors
  static const phoneEmptyError = "يجب إدخال $phoneNumber";
  static const phoneInvalidError = "$phoneNumber غير صحيح";
  static const phoneStartError = "يجب أن يبدأ $phoneNumber بـ 9";
  static const phoneLengthError = "يجب أن يتكون $phoneNumber  من  9 أرقام";


  // Password validation errors
  static const passwordEmptyError ="يجب إدخال $password";
  static const passwordShortError = "يجب أن تحتوي $password على الأقل على ٨ أحرف";
  static const passwordWeakError = "يجب أن تحتوي كلمة المرور على حروف وأرقام";
  static const passwordSpecialCharError = "يجب أن تحتوي كلمة المرور على حرف خاص (@#\$%)";
  // username validation errors
  static const nameEmptyError = "يجب إدخال اسم المستخدم";
  static const nameShortError = "يجب أن يحتوي الاسم  على الأقل على ٣ أحرف";


  // Common errors
  static const invalidCredentials = "بيانات الدخول غير صحيحة";
  static const networkError = "حدث خطأ في الاتصال بالإنترنت";
  static const serverError = "حدث خطأ في السيرفر، يرجى المحاولة لاحقًا";
}