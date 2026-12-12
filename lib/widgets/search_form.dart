import 'package:flutter/material.dart';

class SearchForm extends StatefulWidget {
  const SearchForm({super.key, required this.onSearch});

  final ValueChanged<String> onSearch;

  @override
  State<SearchForm> createState() => _SearchFormState();
}

class _SearchFormState extends State<SearchForm> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Escribe el nombre de un plato';
    if (text.length < 3) return 'Usa al menos 3 letras';
    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(text)) {
      return 'Solo letras, en inglés (ej. chicken)';
    }
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSearch(_controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: TextFormField(
        controller: _controller,
        validator: _validate,
        onFieldSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: 'Buscar receta',
          border: const OutlineInputBorder(),
          suffixIcon: IconButton(
            tooltip: 'Buscar',
            icon: const Icon(Icons.search),
            onPressed: _submit,
          ),
        ),
      ),
    );
  }
}
