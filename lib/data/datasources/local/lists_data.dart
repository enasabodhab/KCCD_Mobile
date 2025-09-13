import 'package:flutter/material.dart';

// List<DropdownMenuItem<dynamic>>? gender = [
//   DropdownMenuItem(value: 'ذكر', child: Text('ذكر')),
//   DropdownMenuItem(value: 'أنثى', child: Text('أنثى')),
// ];
//
// List<DropdownMenuItem<dynamic>>? sectors = [
//   DropdownMenuItem(value: 1, child: Text('الكسوة الجامع الكبير')),
//   DropdownMenuItem(value: 2, child: Text('الكسوة ساحة الحكماء')),
//   DropdownMenuItem(value: 3, child: Text('الكسوة حارة الصفير')),
//   DropdownMenuItem(value: 4, child: Text('الكسوة حارة الفرن الآلي')),
//   DropdownMenuItem(value: 5, child: Text('الكسوة حارة بيت الشيخ')),
//   DropdownMenuItem(value: 6, child: Text('الكسوة حارة بيت الزهنان')),
//   DropdownMenuItem(value: 7, child: Text('الكسوة حارة الجدارين')),
//   DropdownMenuItem(value: 8, child: Text('الكسوة جامع علي')),
//   DropdownMenuItem(value: 9, child: Text('الكسوة حارة منشرة سعيد')),
//   DropdownMenuItem(value: 10, child: Text('الكسوة حارة أيوب')),
//   DropdownMenuItem(value: 11, child: Text('الكسوة حارة فنصة')),
//   DropdownMenuItem(value: 12, child: Text('الكسوة حارة النهر')),
//   DropdownMenuItem(value: 13, child: Text('الكسوة الحارة الغربية')),
//   DropdownMenuItem(value: 14, child: Text('الكسوة جامع أبو بكر')),
//   DropdownMenuItem(value: 15, child: Text('الكسوة المنصورة')),
//   DropdownMenuItem(value: 16, child: Text('الكسوة طريق خولة')),
//   DropdownMenuItem(value: 17, child: Text('الكسوة وحدة المياه')),
//   DropdownMenuItem(value: 18, child: Text('الكسوة طريق العشاق')),
//   DropdownMenuItem(value: 19, child: Text('الكسوة جامع أنس')),
//   DropdownMenuItem(value: 20, child: Text('الكسوة حارة الديراني')),
//   DropdownMenuItem(value: 21, child: Text('الكسوة دوار الثوم')),
//   DropdownMenuItem(value: 22, child: Text('الكسوة حارة حجازي')),
//   DropdownMenuItem(value: 23, child: Text('الكسوة حارة الحلاق')),
//   DropdownMenuItem(value: 24, child: Text('الكسوة حارة المؤسسة')),
//   DropdownMenuItem(value: 25, child: Text('الكسوة الدوار الكبير')),
//   DropdownMenuItem(value: 26, child: Text('الكسوة طريق الكعامات')),
//   DropdownMenuItem(value: 27, child: Text('الكسوة مفرق الحرجلة')),
//   DropdownMenuItem(value: 28, child: Text('الكسوة السكة')),
//   DropdownMenuItem(value: 29, child: Text('الكسوة شراكس')),
//   DropdownMenuItem(value: 30, child: Text('الكسوة شارع الاستراحات')),
//   DropdownMenuItem(value: 31, child: Text('الكسوة رومينزا')),
//   DropdownMenuItem(value: 32, child: Text('الكسوة شارع الباسل')),
//   DropdownMenuItem(value: 33, child: Text('الكسوة مشفى الأماني')),
//   DropdownMenuItem(value: 34, child: Text('الكسوة حديقة العبد')),
//   DropdownMenuItem(value: 35, child: Text('الكسوة نازحين شمالية')),
//   DropdownMenuItem(value: 36, child: Text('الكسوة نازحين غربية')),
//   DropdownMenuItem(value: 37, child: Text('الكسوة حارة التربة')),
// ];
// List<DropdownMenuItem<dynamic>>? healthStatus = [
//   DropdownMenuItem(value: 'سليم', child: Text('سليم')),
//   DropdownMenuItem(value: 'مرض بسيط', child: Text('مرض بسيط')),
//   DropdownMenuItem(value: 'مرض خطير', child: Text('مرض خطير')),
//   DropdownMenuItem(value: 'متوفي', child: Text('متوفي')),
// ];
// List<DropdownMenuItem<dynamic>>? eduLevel = [
//   DropdownMenuItem(value: 'شهادة إعدادية', child: Text('شهادة إعدادية')),
//   DropdownMenuItem(value: 'شهادة ثانوية', child: Text('شهادة ثانوية')),
//   DropdownMenuItem(value: 'معهد تقاني', child: Text('معهد تقاني')),
//   DropdownMenuItem(value: 'بكالوريوس', child: Text('بكالوريوس')),
//   DropdownMenuItem(value: 'ماجستير', child: Text('ماجستير')),
//   DropdownMenuItem(value: 'دكتوراه', child: Text('دكتوراه')),
// ];
// List<DropdownMenuItem<dynamic>>? studyYear = [
//   DropdownMenuItem(value: 'سنة أولى', child: Text('سنة أولى')),
//   DropdownMenuItem(value: 'سنة ثانية', child: Text('سنة ثانية')),
//   DropdownMenuItem(value: 'سنة ثالثة', child: Text('سنة ثالثة')),
//   DropdownMenuItem(value: 'سنة رابعة', child: Text('سنة رابعة')),
//   DropdownMenuItem(value: 'سنة خامسة', child: Text('سنة خامسة')),
//   DropdownMenuItem(value: 'سنة سادسة', child: Text('سنة سادسة')),
//   DropdownMenuItem(value: 'خريج', child: Text('خريج')),
// ];
//
// Map<int, String> programsMap = {
//   1: "برنامج المتطوعين",
//   2: "برنامج كفالة طالب علم فقير",
//   3: "برنامج دورات الكبار",
//   4: "برنامج دورات الصغار",
//   5: "برنامج المكتبة",
// };
//
enum TaskStatus {
  pending,
  inProgress,
  done;

  static TaskStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'to_do':
        return TaskStatus.pending;
      case 'in_progress':
        return TaskStatus.inProgress;
      case 'done':
        return TaskStatus.done;
      default:
        return TaskStatus.pending;
    }
  }

  String toApiString() {
    switch (this) {
      case TaskStatus.pending:
        return 'to_do';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.done:
        return 'done';
    }
  }

  String get label {
    switch (this) {
      case TaskStatus.pending:
        return 'قيد الانتظار';
      case TaskStatus.inProgress:
        return 'جاري التنفيذ';
      case TaskStatus.done:
        return 'تم الإنجاز';
    }
  }

  // أيقونات لكل حالة
  String get icon {
    switch (this) {
      case TaskStatus.pending:
        return '⏳';
      case TaskStatus.inProgress:
        return '🔧';
      case TaskStatus.done:
        return '✅';
    }
  }
}
//
// List<DropdownMenuItem<dynamic>>? motherSocialSatate = [
//   DropdownMenuItem(value: 'مطلقة', child: Text('مطلقة')),
//   DropdownMenuItem(value: 'أرملة', child: Text('أرملة')),
//   DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
// ];
// List<DropdownMenuItem<dynamic>>? deathReasons = [
//   DropdownMenuItem(value: 'شهيد', child: Text('شهيد')),
//   DropdownMenuItem(value: 'وفاة طبيعية', child: Text('وفاة طبيعية')),
//   //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
// ];
// List<DropdownMenuItem<dynamic>>? housingConidtions = [
//   DropdownMenuItem(value: 'جيد', child: Text('جيد')),
//   DropdownMenuItem(value: 'وسط', child: Text('وسط')),
//   DropdownMenuItem(value: 'سيء', child: Text('سيئ')),
//   //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
// ];
// List<DropdownMenuItem<dynamic>>? housingType = [
//   DropdownMenuItem(value: 'ملك', child: Text('ملك')),
//   DropdownMenuItem(value: 'أجرة', child: Text('أجرة')),
//   DropdownMenuItem(value: 'استضافة', child: Text('استضافة')),
//   //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
// ];
// List<DropdownMenuItem<dynamic>>? eduState = [
//   DropdownMenuItem(value: 'مستمر في الدراسة', child: Text('مستمر في الدراسة')),
//   DropdownMenuItem(value: 'متسرب من المدرسة', child: Text('متسرب من المدرسة')),
//   DropdownMenuItem(value: 'راسب في صفه', child: Text('راسب في صفه')),
//   DropdownMenuItem(value: 'لم يلتحق بالمدرسة بعد', child: Text('لم يلتحق بالمدرسة بعد')),
//   DropdownMenuItem(value: 'أنهي المرحلة الدراسية', child: Text('أنهي المرحلة الدراسية')),
//   //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
// ];
// List<DropdownMenuItem<dynamic>>? relations = [
//   DropdownMenuItem(value: 'الأخ', child: Text('الأخ')),
//   DropdownMenuItem(value: 'الأخت', child: Text('الأخت')),
//   DropdownMenuItem(value: 'الجد', child: Text('الجد')),
//   DropdownMenuItem(value: 'الجدة', child: Text('الجدة')),
//   DropdownMenuItem(value: 'العم', child: Text('العم')),
//   DropdownMenuItem(value: 'العمة', child: Text('العمة')),
//   DropdownMenuItem(value: 'الخال', child: Text('الخال')),
//   DropdownMenuItem(value: 'الخالة', child: Text('الخالة')),
//   DropdownMenuItem(value: 'قريب اخر', child: Text('قريب اخر')),
// ];
// Map<bool, String> yesNoMap = {true: "نعم", false: "لا"};
// List<DropdownMenuItem<String>>? grades = [
//   DropdownMenuItem(value: 'الأول الابتدائي', child: Text('الأول الابتدائي')),
//   DropdownMenuItem(value: 'الثاني الابتدائي', child: Text('الثاني الابتدائي')),
//   DropdownMenuItem(value: 'الثالث الابتدائي', child: Text('الثالث الابتدائي')),
//   DropdownMenuItem(value: 'الرابع الابتدائي', child: Text('الرابع الابتدائي')),
//   DropdownMenuItem(value: 'الخامس الابتدائي', child: Text('الخامس الابتدائي')),
//   DropdownMenuItem(value: 'السادس الابتدائي', child: Text('السادس الابتدائي')),
//   DropdownMenuItem(value: 'الأول المتوسط', child: Text('الأول المتوسط')),
//   DropdownMenuItem(value: 'الثاني المتوسط', child: Text('الثاني المتوسط')),
//   DropdownMenuItem(value: 'الثالث المتوسط', child: Text('الثالث المتوسط')),
//   DropdownMenuItem(value: 'الأول الثانوي', child: Text('الأول الثانوي')),
//   DropdownMenuItem(value: 'الثاني الثانوي', child: Text('الثاني الثانوي')),
//   DropdownMenuItem(value: 'الثالث الثانوي', child: Text('الثالث الثانوي')),
//   DropdownMenuItem(value: 'لا يوجد', child: Text('لا يوجد')),
// ];
//
//

/// 🔹 دالة عامة لتحويل أي List لقائمة DropdownMenuItem
List<DropdownMenuItem<T>> buildDropdownItems<T>(List<T> values) {
  return values
      .map((v) => DropdownMenuItem<T>(value: v, child: Text(v.toString())))
      .toList();
}

/// 🔹 دالة لتحويل Map (قيمة/نص معروض) إلى DropdownMenuItem
List<DropdownMenuItem<K>> buildDropdownItemsFromMap<K, V>(Map<K, V> map) {
  return map.entries
      .map(
        (entry) => DropdownMenuItem<K>(
          value: entry.key,
          child: Text(entry.value.toString()),
        ),
      )
      .toList();
}

/// ----------------------
/// 🔹 القيم النصية
/// ----------------------
Map<bool, String> yesNoMap = {true: "نعم", false: "لا"};
final genders = ["ذكر", "أنثى"];

final healthStatuses = ["سليم", "مرض بسيط", "مرض خطير", "متوفي"];

final eduLevels = [
  "شهادة إعدادية",
  "شهادة ثانوية",
  "معهد تقاني",
  "بكالوريوس",
  "ماجستير",
  "دكتوراه",
];

final studyYears = [
  "سنة أولى",
  "سنة ثانية",
  "سنة ثالثة",
  "سنة رابعة",
  "سنة خامسة",
  "سنة سادسة",
  "خريج",
];

final motherSocialStates = ["مطلقة", "أرملة", "متزوجة من الأب"];

final deathReasons = ["شهيد", "وفاة طبيعية"];

final housingConditions = ["جيد", "وسط", "سيء"];

final housingTypes = ["ملك", "أجرة", "استضافة"];

final eduStates = [
  "مستمر في الدراسة",
  "متسرب من المدرسة",
  "راسب في صفه",
  "لم يلتحق بالمدرسة بعد",
  "أنهى المرحلة الدراسية",
];
final lifeStates = ["متوفي", "على قيد الحياة"];

final relations = [
  "الأخ",
  "الأخت",
  "الجد",
  "الجدة",
  "العم",
  "العمة",
  "الخال",
  "الخالة",
  "قريب اخر",
];
final familyHealthStatus = [
  "سليم",
  "ذو إعاقة حركية",
  "مريض مرض خطير",
  "مريض مرض بسيط",
  "متوفي"
];

final grades = [
  "الأول الابتدائي",
  "الثاني الابتدائي",
  "الثالث الابتدائي",
  "الرابع الابتدائي",
  "الخامس الابتدائي",
  "السادس الابتدائي",
  "الأول المتوسط",
  "الثاني المتوسط",
  "الثالث المتوسط",
  "الأول الثانوي",
  "الثاني الثانوي",
  "الثالث الثانوي",
 // "لا يوجد",
];

/// ----------------------
/// 🔹 القطاعات كـ Map
/// ----------------------
final sectorsMap = {
  1: "الكسوة الجامع الكبير",
  2: "الكسوة ساحة الحكماء",
  3: "الكسوة حارة الصفير",
  4: "الكسوة حارة الفرن الآلي",
  5: "الكسوة حارة بيت الشيخ",
  6: "الكسوة حارة بيت الزهنان",
  7: "الكسوة حارة الجدارين",
  8: "الكسوة جامع علي",
  9: "الكسوة حارة منشرة سعيد",
  10: "الكسوة حارة أيوب",
  11: "الكسوة حارة فنصة",
  12: "الكسوة حارة النهر",
  13: "الكسوة الحارة الغربية",
  14: "الكسوة جامع أبو بكر",
  15: "الكسوة المنصورة",
  16: "الكسوة طريق خولة",
  17: "الكسوة وحدة المياه",
  18: "الكسوة طريق العشاق",
  19: "الكسوة جامع أنس",
  20: "الكسوة حارة الديراني",
  21: "الكسوة دوار الثوم",
  22: "الكسوة حارة حجازي",
  23: "الكسوة حارة الحلاق",
  24: "الكسوة حارة المؤسسة",
  25: "الكسوة الدوار الكبير",
  26: "الكسوة طريق الكعامات",
  27: "الكسوة مفرق الحرجلة",
  28: "الكسوة السكة",
  29: "الكسوة شراكس",
  30: "الكسوة شارع الاستراحات",
  31: "الكسوة رومينزا",
  32: "الكسوة شارع الباسل",
  33: "الكسوة مشفى الأماني",
  34: "الكسوة حديقة العبد",
  35: "الكسوة نازحين شمالية",
  36: "الكسوة نازحين غربية",
  37: "الكسوة حارة التربة",
};
final programsMap = {
  1: "برنامج المتطوعين",
  2: "برنامج كفالة طالب علم فقير",
  3: "برنامج دورات الكبار",
  4: "برنامج دورات الصغار",
  5: "برنامج المكتبة",
};

/// ----------------------
/// 🔹 أمثلة على استخدام الـ Dropdown
/// ----------------------
final genderItems = buildDropdownItems(genders);
final healthStatusItems = buildDropdownItems(healthStatuses);
final eduLevelItems = buildDropdownItems(eduLevels);
final studyYearItems = buildDropdownItems(studyYears);
final motherSocialStateItems = buildDropdownItems(motherSocialStates);
final deathReasonItems = buildDropdownItems(deathReasons);
final housingConditionItems = buildDropdownItems(housingConditions);
final housingTypeItems = buildDropdownItems(housingTypes);
final eduStateItems = buildDropdownItems(eduStates);
final relationItems = buildDropdownItems(relations);
final gradeItems = buildDropdownItems(grades);
final lifeStatesItems = buildDropdownItems(lifeStates);
final familyHealthStatusItems = buildDropdownItems(familyHealthStatus);

final programsItems = buildDropdownItemsFromMap(programsMap);
final sectorItems = buildDropdownItemsFromMap(sectorsMap);
final yesNoItems = buildDropdownItemsFromMap(yesNoMap);

