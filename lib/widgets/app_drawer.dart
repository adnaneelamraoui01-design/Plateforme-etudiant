import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/student.dart';

class AppDrawer extends StatelessWidget {
  final Student student;

  const AppDrawer({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final String initial =
        student.nom.isNotEmpty ? student.nom[0].toUpperCase() : '?';

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(student.nom),
            accountEmail: Text('Matricule : ${student.matricule}'),
            currentAccountPicture: CircleAvatar(
              child: Text(
                initial,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.grade),
            title: const Text('Mes notes'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(
                context,
                AppRoutes.grades,
                arguments: student,
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Déconnexion'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}