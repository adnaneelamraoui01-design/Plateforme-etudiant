import '../models/student.dart';
import '../models/grade.dart';

final List<Student> students = [
  Student(
    matricule: '123456',
    nom: 'John Doe',
    filiere: 'Informatique',
    password: 'password123',
    grades: [
      Grade(module: 'Math', note: 15.5),
      Grade(module: 'Physics', note: 14.0),
      Grade(module: 'Chemistry', note: 12.5),
      Grade(module: 'Biology', note: 13.0),
    ],
  ),
  Student(
    matricule: '2345678',
    nom: 'Jane Smith',
    filiere: 'Mathematics',
    password: 'password456',
    grades: [
      Grade(module: 'Math', note: 18.0),
      Grade(module: 'Physics', note: 16.5),
      Grade(module: 'Chemistry', note: 17.0),
      Grade(module: 'Biology', note: 16.0),
    ],
  ),

];
