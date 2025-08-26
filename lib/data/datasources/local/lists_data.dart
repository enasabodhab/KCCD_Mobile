import 'package:flutter/material.dart';

List<DropdownMenuItem<dynamic>>? gender = [
  DropdownMenuItem(value: 'ذكر', child: Text('ذكر')),
  DropdownMenuItem(value: 'أنثى', child: Text('أنثى')),
];

List<DropdownMenuItem<dynamic>>? sectors = [
  DropdownMenuItem(value: 1, child: Text('الكسوة الجامع الكبير')),
  DropdownMenuItem(value: 2, child: Text('الكسوة ساحة الحكماء')),
  DropdownMenuItem(value: 3, child: Text('الكسوة حارة الصفير')),
  DropdownMenuItem(value: 4, child: Text('الكسوة حارة الفرن الآلي')),
  DropdownMenuItem(value: 5, child: Text('الكسوة حارة بيت الشيخ')),
  DropdownMenuItem(value: 6, child: Text('الكسوة حارة بيت الزهنان')),
  DropdownMenuItem(value: 7, child: Text('الكسوة حارة الجدارين')),
  DropdownMenuItem(value: 8, child: Text('الكسوة جامع علي')),
  DropdownMenuItem(value: 9, child: Text('الكسوة حارة منشرة سعيد')),
  DropdownMenuItem(value: 10, child: Text('الكسوة حارة أيوب')),
  DropdownMenuItem(value: 11, child: Text('الكسوة حارة فنصة')),
  DropdownMenuItem(value: 12, child: Text('الكسوة حارة النهر')),
  DropdownMenuItem(value: 13, child: Text('الكسوة الحارة الغربية')),
  DropdownMenuItem(value: 14, child: Text('الكسوة جامع أبو بكر')),
  DropdownMenuItem(value: 15, child: Text('الكسوة المنصورة')),
  DropdownMenuItem(value: 16, child: Text('الكسوة طريق خولة')),
  DropdownMenuItem(value: 17, child: Text('الكسوة وحدة المياه')),
  DropdownMenuItem(value: 18, child: Text('الكسوة طريق العشاق')),
  DropdownMenuItem(value: 19, child: Text('الكسوة جامع أنس')),
  DropdownMenuItem(value: 20, child: Text('الكسوة حارة الديراني')),
  DropdownMenuItem(value: 21, child: Text('الكسوة دوار الثوم')),
  DropdownMenuItem(value: 22, child: Text('الكسوة حارة حجازي')),
  DropdownMenuItem(value: 23, child: Text('الكسوة حارة الحلاق')),
  DropdownMenuItem(value: 24, child: Text('الكسوة حارة المؤسسة')),
  DropdownMenuItem(value: 25, child: Text('الكسوة الدوار الكبير')),
  DropdownMenuItem(value: 26, child: Text('الكسوة طريق الكعامات')),
  DropdownMenuItem(value: 27, child: Text('الكسوة مفرق الحرجلة')),
  DropdownMenuItem(value: 28, child: Text('الكسوة السكة')),
  DropdownMenuItem(value: 29, child: Text('الكسوة شراكس')),
  DropdownMenuItem(value: 30, child: Text('الكسوة شارع الاستراحات')),
  DropdownMenuItem(value: 31, child: Text('الكسوة رومينزا')),
  DropdownMenuItem(value: 32, child: Text('الكسوة شارع الباسل')),
  DropdownMenuItem(value: 33, child: Text('الكسوة مشفى الأماني')),
  DropdownMenuItem(value: 34, child: Text('الكسوة حديقة العبد')),
  DropdownMenuItem(value: 35, child: Text('الكسوة نازحين شمالية')),
  DropdownMenuItem(value: 36, child: Text('الكسوة نازحين غربية')),
  DropdownMenuItem(value: 37, child: Text('الكسوة حارة التربة')),
];
List<DropdownMenuItem<dynamic>>? healthStatus = [
  DropdownMenuItem(value: 'سليم', child: Text('سليم')),
  DropdownMenuItem(value: 'مرض بسيط', child: Text('مرض بسيط')),
  DropdownMenuItem(value: 'مرض خطير', child: Text('مرض خطير')),
  DropdownMenuItem(value: 'متوفي', child: Text('متوفي')),
];
List<DropdownMenuItem<dynamic>>? eduLevel = [
  DropdownMenuItem(value: 'شهادة إعدادية', child: Text('شهادة إعدادية')),
  DropdownMenuItem(value: 'شهادة ثانوية', child: Text('شهادة ثانوية')),
  DropdownMenuItem(value: 'معهد تقاني', child: Text('معهد تقاني')),
  DropdownMenuItem(value: 'بكالوريوس', child: Text('بكالوريوس')),
  DropdownMenuItem(value: 'ماجستير', child: Text('ماجستير')),
  DropdownMenuItem(value: 'دكتوراه', child: Text('دكتوراه')),
];
List<DropdownMenuItem<dynamic>>? studyYear = [
  DropdownMenuItem(value: 'سنة أولى', child: Text('سنة أولى')),
  DropdownMenuItem(value: 'سنة ثانية', child: Text('سنة ثانية')),
  DropdownMenuItem(value: 'سنة ثالثة', child: Text('سنة ثالثة')),
  DropdownMenuItem(value: 'سنة رابعة', child: Text('سنة رابعة')),
  DropdownMenuItem(value: 'سنة خامسة', child: Text('سنة خامسة')),
  DropdownMenuItem(value: 'سنة سادسة', child: Text('سنة سادسة')),
  DropdownMenuItem(value: 'خريج', child: Text('خريج')),
];

Map<int, String> programsMap = {
  1: "برنامج المتطوعين",
  2: "برنامج كفالة طالب علم فقير",
  3: "برنامج دورات الكبار",
  4: "برنامج دورات الصغار",
  5: "برنامج المكتبة",
};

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

List<DropdownMenuItem<dynamic>>? motherSocialSatate = [
  DropdownMenuItem(value: 'مطلقة', child: Text('مطلقة')),
  DropdownMenuItem(value: 'أرملة', child: Text('أرملة')),
  DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
];
List<DropdownMenuItem<dynamic>>? deathReasons = [
  DropdownMenuItem(value: 'شهيد', child: Text('شهيد')),
  DropdownMenuItem(value: 'وفاة طبيعية', child: Text('وفاة طبيعية')),
  //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
];List<DropdownMenuItem<dynamic>>? housingConidtions = [
  DropdownMenuItem(value: 'جيد', child: Text('جيد')),
  DropdownMenuItem(value: 'وسط', child: Text('وسط')),
  DropdownMenuItem(value: 'سيء', child: Text('سيئ')),
  //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
];
List<DropdownMenuItem<dynamic>>? housingType = [
  DropdownMenuItem(value: 'ملك', child: Text('ملك')),
  DropdownMenuItem(value: 'أجرة', child: Text('أجرة')),
  DropdownMenuItem(value: 'استضافة', child: Text('استضافة')),
  //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
];
List<DropdownMenuItem<dynamic>>? eduState = [
  DropdownMenuItem(value: 'مستمر', child: Text('مستمر')),
  DropdownMenuItem(value: 'منقطع', child: Text('منقطع')),
  //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
];
List<DropdownMenuItem<dynamic>>? relations = [
  DropdownMenuItem(value: 'الأخ', child: Text('الأخ')),
  DropdownMenuItem(value: 'الأخت', child: Text('وفاة طبيعية')),
  DropdownMenuItem(value: 'الجد', child: Text('الأخت')),
  DropdownMenuItem(value: 'الجدة', child: Text('الجدة')),
  DropdownMenuItem(value: 'العم', child: Text('العم')),
  DropdownMenuItem(value: 'العمة', child: Text( 'العمة')),
  DropdownMenuItem(value: 'الخال', child: Text( 'الخال')),
  DropdownMenuItem(value: 'الخالة', child: Text('الخالة')),
  DropdownMenuItem(value: 'قريب اخر', child: Text('قريب اخر')),
  //DropdownMenuItem(value: 'متزوجة من الأب', child: Text('متزوجة من الأب')),
];
Map<bool, String> yesNoMap = {true: "نعم", false: "لا"};
