import 'package:flutter/material.dart';
import 'package:user/preferences/user_preferences.dart';

class UserName extends StatefulWidget {
  const UserName({super.key, required this.onSaved});
  final ValueChanged<String> onSaved;

  @override
  State<UserName> createState() => _UserNameState();
}

class _UserNameState extends State<UserName> {
  Future<void> _loadUserNameFromPreferences() async {
    final name = await UserPreferences.getUserName();
    if (!mounted) return;
    setState(() {
      nameController.text = name;
    });
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _nameKey = GlobalKey<FormFieldState<String>>();
  TextEditingController nameController = TextEditingController();
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _loadUserNameFromPreferences();
  }

  bool _checkFormValid() {
    return _nameKey.currentState?.isValid ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: () {
        setState(() {
          _isFormValid = _checkFormValid();
        });
      },
      child: Column(
        children: [
          TextFormField(
            key: _nameKey,
            controller: nameController,
            decoration: InputDecoration(
              hintText: 'Max Mustermann',
              labelText: 'Name',
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blueGrey, width: 2),
              ),
            ),
            validator: (value) {
              final nameRegex = RegExp(r"^[\p{L}\s'-]+$", unicode: true);

              if (value == null || value.trim().isEmpty) {
                return 'Bitte geben Sie Ihren Namen ein.';
              } else if (!nameRegex.hasMatch(value)) {
                return 'Der Name darf nur aus Buchstaben bestehen.';
              }
              return null;
            },
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _isFormValid
                ? () async {
                    if (_formKey.currentState!.validate()) {
                      final name = nameController.text.trim();
                      await UserPreferences.setUserName(name);
                      if (!mounted) return;
                      widget.onSaved(name);
                      setState(() {
                        _isFormValid = false;
                      });
                    }
                  }
                : null,
            child: Text('Speichern'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}
