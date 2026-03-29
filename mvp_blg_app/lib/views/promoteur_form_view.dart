import 'package:flutter/material.dart';
import 'package:mvp_blg_app/models/new_promoteur.dart';
import 'package:mvp_blg_app/presenters/promoteur_form_presenter.dart';

class PromoteurFormView extends StatefulWidget {
  final PromoteurAdd? promoteur;

  const PromoteurFormView({super.key, this.promoteur});

  @override
  State<PromoteurFormView> createState() => _PromoteurFormViewState();
}

class _PromoteurFormViewState extends State<PromoteurFormView>
    implements PromoteurFormViewContract {
  final _formKey = GlobalKey<FormState>();
  late PromoteurFormPresenter _presenter;

  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _presenter = PromoteurFormPresenter(this);

    if (widget.promoteur != null) {
      _nomController.text = widget.promoteur!.nom;
      _prenomController.text = widget.promoteur!.prenom;
      _emailController.text = widget.promoteur!.email;
      _telephoneController.text = widget.promoteur!.telephone;
    }
  }

  void _savePromoteur() {
    if (_formKey.currentState!.validate()) {
      final promoteur = PromoteurAdd(
        id: widget.promoteur?.id,
        nom: _nomController.text.trim(),
        prenom: _prenomController.text.trim(), // ✅ Corrigé
        email: _emailController.text.trim(),
        telephone: _telephoneController.text.trim(),
      );
      if (widget.promoteur == null) {
        _presenter.ajouterPromoteur(promoteur);
      } else {
        _presenter.modifierPromoteur(promoteur);
      }
    }
  }

  @override
  void onSaveSuccess() {
    Navigator.pop(context, true);
  }

  @override
  void onSaveError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Erreur : $message')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.promoteur == null
              ? 'Ajouter un promoteur'
              : 'Modifier le promoteur',
        ),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _nomController,
                      decoration: InputDecoration(
                        labelText: 'Nom',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Nom requis'
                          : null,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _prenomController,
                      decoration: InputDecoration(
                        labelText: 'Prénom',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Prénom requis'
                          : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Email requis';
                  }
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  if (!emailRegex.hasMatch(value.trim())) {
                    return 'Email invalide';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _telephoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Téléphone',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Téléphone requis';
                  }
                  final phoneRegex = RegExp(r'^[0-9]{8,15}$');
                  if (!phoneRegex.hasMatch(value.trim())) {
                    return 'Numéro invalide (8-15 chiffres)';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _savePromoteur,
                  icon: Icon(
                    widget.promoteur == null ? Icons.person_add : Icons.edit,
                  ),
                  label: Text(
                    widget.promoteur == null ? 'Ajouter' : 'Modifier',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
