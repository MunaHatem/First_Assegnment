import 'dart:io';
List<Map<String,dynamic>> students=[];

int counter=1;
void main(){
  String appname="Student Managment";
  print(appname);
  bool work=true;
  while(work){
  ShowMessage();
  stdout.write("Choose Number:");
  String number=stdin.readLineSync() ?? "";

  switch(number){
    case "1":
      addStudent();
      break;
    case "2":
      removeStudent();
      break;
    case "3":
      showStudents();
      break;
    case "4":
      findStudent();
      break;
    case "5":
      work= false;
      break;
    default:
      print("Invalid Number");
      break;
  }
  }
 
}

void ShowMessage(){
  print("Choose 1 to Add Student");
  print("Choose 2 to Remove Student");
  print("Choose 3 to Show Students");
  print("Choose 4 to Find Student");
  print("Choose 5 to Stop The System");
}

void addStudent(){
  stdout.write("Enter Name:");
  String name=stdin.readLineSync() ?? "";

  stdout.write("Enter Level:");
  int level=int.tryParse(stdin.readLineSync() ?? "") ?? 1;

  stdout.write("Enter Department:");
  String department=stdin.readLineSync() ?? "";

  stdout.write("Enter GPA:");
  double gpa=double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;

  students.add({
    'id': counter++,
    'name':name,
    'department':department,
    'level':level,
    'gpa':gpa
  });
  print("The Additiion was successfully completed");
}

void removeStudent(){
  stdout.write("Enter ID:");
  int? id=int.tryParse(stdin.readLineSync() ?? "");
  if(id==null){
    print("Invalid");
    return;
  }

  students.removeWhere((student)=>student['id']==id);
  print("Remove Done");

}

void showStudents(){
  if(students.isEmpty){
     print("The List is Empty");
      return;
  }

  for(var student in students){
    print("ID: ${student['id']} | Name: ${student['name']} | Department: ${student['department']} | Level: ${student['level']} | GPA: ${student['gpa']}");
  }
}

void findStudent(){
  stdout.write("Enter ID:");
  int? id=int.tryParse(stdin.readLineSync() ?? "");
  if(id==null){
    print("Invalid");
    return;
  }
  for(var student in students){
    if(student['id']==id){
      print("ID: ${student['id']} | Name: ${student['name']} | Department: ${student['department']} | Level: ${student['level']} | GPA: ${student['gpa']}");
      return;
   }
  }
  print("Student Is Not Found!");
}