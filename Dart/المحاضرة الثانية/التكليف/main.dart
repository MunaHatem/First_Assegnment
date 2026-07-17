import 'dart:io';

// القائمة العامة لتخزين الطلاب (المطلوب في السؤال الثاني)
List<Map<String, dynamic>> students = [];
int counter = 1;

void main() {
  String appname = "Student Assignment Management";
  print("====== $appname ======");
  
  bool work = true;
  while (work) {
    ShowMessage();
    stdout.write("Choose Number: ");
    String number = stdin.readLineSync() ?? "";

    switch (number) {
      case "1":
        // السؤال الأول: إدخال طالب وحساب المكافأة والنجاح
        calculateBonus();
        break;
      case "2":
        // السؤال الثاني: إضافة طالب بالمعاملات المسماة الاختيارية
        addNewStudentInteractive();
        break;
      case "3":
        // السؤال الثاني: عرض الطلاب الذين درجاتهم أكبر من 60 باستخدام حلقة for
        showSuccessfulStudents();
        break;
      case "4":
        // السؤال الثالث: دالة القسمة الآمنة ومعالجة الأخطاء
        divideInteractive();
        break;
      case "5":
        work = false;
        print("System Stopped. Goodbye!");
        break;
      default:
        print("Invalid Number, please try again.");
        break;
    }
    print("----------------------------------------");
  }
}

// قائمة الخيارات التفاعلية المحدثة للتكليف
void ShowMessage() {
  print("\nChoose 1: Calculate Student Bonus & Result (Q1)");
  print("Choose 2: Add Student with Named Parameters (Q2)");
  print("Choose 3: Show Students with Grades > 60 (Q2)");
  print("Choose 4: Secure Division with Error Handling (Q3)");
  print("Choose 5: Stop The System");
}

// ==================== حل السؤال الأول ====================
void calculateBonus() {
  print("\n--- Question 1: Student Bonus & Status ---");
  stdout.write("Enter Student Name: ");
  String studentName = stdin.readLineSync() ?? "";

  stdout.write("Enter Exam Grade: ");
  double testGrade = double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;

  // استخدام العمليات الحسابية لزيادة الدرجة بمقدار 5 كمكافأة
  testGrade += 5; 
  print("Grade after +5 bonus: $testGrade");

  // فحص حالة الطالب باستخدام الشرط
  if (testGrade >= 50) {
    print("Result for $studentName: ناجح (Passed)");
  } else {
    print("Result for $studentName: راسب (Failed)");
  }
}

// ==================== حل السؤال الثاني ====================

// دالة الإضافة المطلوبة في التكليف: معاملات مسماة واختيارية (نفس المطلوب تماماً)
void addStudent({String? name, int? age, double? grade}) {
  students.add({
    'id': counter++,
    'name': name ?? "Unknown Name",   // التعامل مع القيم الفارغة باستخدام ??
    'age': age ?? 18,                // قيمة افتراضية للسن
    'grade': grade ?? 0.0,           // قيمة افتراضية للدرجة
  });
  print("Student added successfully!");
}

// دالة تفاعلية لقراءة البيانات من المستخدم ثم تمريرها للدالة المسماة أعلاه
void addNewStudentInteractive() {
  print("\n--- Question 2: Add Student ---");
  stdout.write("Enter Name: ");
  String nameInput = stdin.readLineSync() ?? "";
  
  stdout.write("Enter Age: ");
  int? ageInput = int.tryParse(stdin.readLineSync() ?? "");

  stdout.write("Enter Grade: ");
  double? gradeInput = double.tryParse(stdin.readLineSync() ?? "");

  // استدعاء الدالة البرمجية بالمعاملات المسماة الاختيارية كما طُلِب في السؤال الثاني
  addStudent(
    name: nameInput.isEmpty ? null : nameInput,
    age: ageInput,
    grade: gradeInput,
  );
}

// دالة لعرض الطلاب المتفوقين (درجتهم أكبر من 60) باستخدام حلقة for
void showSuccessfulStudents() {
  print("\n--- Question 2: Showing Students with Grade > 60 ---");
  if (students.isEmpty) {
    print("The List is empty. Please add students first!");
    return;
  }

  bool found = false;
  // استخدام حلقة for لعرض الطلاب بناءً على الشرط المطلوبة
  for (var student in students) {
    if (student['grade'] > 60) {
      print("ID: ${student['id']} | Name: ${student['name']} | Age: ${student['age']} | Grade: ${student['grade']}");
      found = true;
    }
  }

  if (!found) {
    print("No students found with grades higher than 60.");
  }
}

// ==================== حل السؤال الثالث ====================

// دالة القسمة المطلوبة: تستقبل رقمين مسماة ومطلوبة (required)
void divideNumbers({required double? first, required double? second}) {
  try {
    // معالجة الـ Null Safety باستخدام ?? بشكل آمن
    double num1 = first ?? 0.0;
    double num2 = second ?? 1.0; // نضع 1 افتراضياً لتفادي القسمة على صفر في حال مررت القيمة فارغة

    print("Trying to divide $num1 by $num2...");

    // فحص المقسم عليه يدويًا لرمي استثناء في حال كان صفراً
    if (num2 == 0) {
      throw Exception("Division by zero error!");
    }

    double result = num1 / num2;
    print("Division Result: $result");

  } catch (e) {
    // طباعة رسالة الخطأ المناسبة عند حدوث استثناء القسمة على صفر
    print("Error: Cannot divide by zero!");
  }
}

// دالة تفاعلية لأخذ الأرقام من المستخدم وتجربة القسمة الآمنة
void divideInteractive() {
  print("\n--- Question 3: Secure Division (try/catch) ---");
  stdout.write("Enter First Number (or press Enter for null): ");
  String firstInput = stdin.readLineSync() ?? "";
  double? num1 = firstInput.isEmpty ? null : double.tryParse(firstInput);

  stdout.write("Enter Second Number (or press Enter for null): ");
  String secondInput = stdin.readLineSync() ?? "";
  double? num2 = secondInput.isEmpty ? null : double.tryParse(secondInput);

  // استدعاء دالة القسمة بالمعاملات المسماة والمطلوبة
  divideNumbers(first: num1, second: num2);
}