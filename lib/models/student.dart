import 'grade.dart';

class Student {
  final String matricule;
  final String nom;
  final String filiere;
  final String password;
  final List<Grade> grades;

  const Student({
    required this.matricule,
    required this.nom,
    required this.filiere,
    required this.password,
    required this.grades,
  });

  double get moyenne {
    if (grades.isEmpty) {
      return 0;
    }
    final double total = grades.fold(0.0, (sum, grade) => sum + grade.note);
    return total / grades.length;
  }
}