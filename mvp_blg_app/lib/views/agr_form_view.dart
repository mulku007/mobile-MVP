import 'package:flutter/material.dart';
import '../models/agr.dart';
import '../presenters/agr_form_presenter.dart';

class AgrFormView extends StatefulWidget {
  final Agr? agr;
  final int promoteurId;

  const AgrFormView({super.key, this.agr, required this.promoteurId});

  @override
  _AgrFormViewState createState() => _AgrFormViewState();
}

class _AgrFormViewState extends State<AgrFormView>
    implements AgrFormViewContract {
  late AgrFormPresenter _presenter;
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _typeActiviteController = TextEditingController();
  final _montantInvestiController = TextEditingController();
  final _descController = TextEditingController();
  final _dateCreationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _presenter = AgrFormPresenter(this);

    if (widget.agr != null) {
      _nomController.text = widget.agr!.nom;
      _descController.text = widget.agr!.description;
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

  void _saveAgr() {
    if (_formKey.currentState!.validate()) {
      final agr = Agr(
        id: widget.agr?.id,
        nom: _nomController.text,
        description: _descController.text,
        typeActivite: _typeActiviteController.text,
        montantInvesti: _montantInvestiController.text,
        promoteurId: widget.promoteurId,
      );
      //_presenter.saveAgr(agr); // Appel effectif au presenter
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.agr != null;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier AGR' : 'Ajouter AGR'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Center(
          child: Container(
            padding: EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    isEditing ? 'Modifier les informations' : 'Nouvelle AGR',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _nomController,
                    decoration: InputDecoration(
                      labelText: 'Nom de l’AGR',
                      prefixIcon: Icon(Icons.business),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? 'Champ obligatoire' : null,
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _typeActiviteController,
                          decoration: InputDecoration(
                            labelText: 'Type d\'activité',
                            prefixIcon: Icon(Icons.work),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) => value == null || value.isEmpty
                              ? 'Type requis'
                              : null,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _montantInvestiController,
                          decoration: InputDecoration(
                            labelText: 'Montant investi',
                            prefixIcon: Icon(Icons.monetization_on),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) => value == null || value.isEmpty
                              ? 'Montant requis'
                              : null,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _descController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Description',
                      prefixIcon: Icon(Icons.description),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Description requise'
                        : null,
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _dateCreationController,
                    decoration: InputDecoration(
                      labelText: 'Date de création',
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Date requise' : null,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Logique d'importation de fichiers (à compléter)
                    },
                    icon: Icon(Icons.attach_file),
                    label: Text('Joindre des documents'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _saveAgr,
                      icon: Icon(
                        isEditing ? Icons.edit : Icons.add,
                        color: Colors.white,
                      ),
                      label: Text(
                        isEditing ? 'Modifier' : 'Ajouter',
                        style: TextStyle(
                          fontSize: 17.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
