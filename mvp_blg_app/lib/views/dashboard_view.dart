import 'package:flutter/material.dart';
import 'package:mvp_blg_app/views/profile_view.dart';
import 'package:mvp_blg_app/views/promoteur_form_view.dart';
import 'package:mvp_blg_app/views/agr_form_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/agr.dart';
import '../services/agr_service.dart';

class DashboardView extends StatefulWidget {
  final int promoteurId;

  const DashboardView({super.key, required this.promoteurId});

  @override
  // ignore: library_private_types_in_public_api
  _DashboardViewState createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final AgrService _agrService = AgrService();
  List<Agr> _agrs = [];

  @override
  void initState() {
    super.initState();
    _loadAgrs();
  }

  Future<void> _loadAgrs() async {
    final agrs = await _agrService.getAgrsByPromoteur(widget.promoteurId);
    setState(() {
      _agrs = agrs;
    });
  }

  void _navigateToForm({Agr? agr}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AgrFormView(agr: agr, promoteurId: widget.promoteurId),
      ),
    );

    if (result == true) {
      _loadAgrs();
    }
  }

  void _deleteAgr(int id) async {
    _agrService.deleteAgr(id);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('AGR supprimé')));
    _loadAgrs();
  }

  void _logout(BuildContext context) async {
    // Nettoie les données de session (SharedPreferences)
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Supprime toutes les données (id, nom, email...)
    // Redirige vers la page de connexion
    // ignore: use_build_context_synchronously
    Navigator.of(context).pushReplacementNamed('/login');
  }

  void _openProfile() {
    // Navigue vers la vue de profil
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileView()),
    );
  }

  void _showAddOptions() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: 200,
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Que souhaitez-vous ajouter ?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              ListTile(
                leading: Icon(Icons.add_business),
                title: Text('Ajouter une AGR'),
                onTap: () {
                  Navigator.pop(context);
                  _navigateToForm();
                },
              ),
              ListTile(
                leading: Icon(Icons.person_add),
                title: Text('Ajouter un Promoteur'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PromoteurFormView(),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard AGR'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'profil') {
                _openProfile();
              } else if (value == 'logout') {
                _logout(context);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profil',
                child: Row(
                  children: [
                    Icon(Icons.person, color: Colors.black54),
                    SizedBox(width: 10),
                    Text('Profil'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.black54),
                    SizedBox(width: 10),
                    Text('Quitter'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),

      body: _agrs.isEmpty
          ? Center(child: Text("Aucun AGR pour l'instant."))
          : ListView.builder(
              itemCount: _agrs.length,
              itemBuilder: (context, index) {
                final agr = _agrs[index];
                return Card(
                  child: ListTile(
                    title: Text(agr.nom),
                    subtitle: Text(agr.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _navigateToForm(agr: agr),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteAgr(agr.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: _showAddOptions,
        // ignore: sort_child_properties_last
        child: Icon(Icons.add),
        tooltip: 'Ajouter une AGR',
      ),
    );
  }
}
