import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String _nom = '';
  String _email = '';

  @override
  void initState() {
    super.initState();
    _loadPromoteurInfo();
  }

  Future<void> _loadPromoteurInfo() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nom = prefs.getString('promoteur_nom') ?? 'Nom inconnu';
      _email = prefs.getString('promoteur_email') ?? 'Email inconnu';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil Promoteur')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Nom'),
              subtitle: Text(_nom),
            ),
            ListTile(
              leading: Icon(Icons.email),
              title: Text('Email'),
              subtitle: Text(_email),
            ),
          ],
        ),
      ),
    );
  }
}
