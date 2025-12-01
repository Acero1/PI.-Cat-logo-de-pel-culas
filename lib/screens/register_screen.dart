import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registrarse")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: userCtrl, decoration: InputDecoration(labelText: "Usuario")),
            TextField(controller: passCtrl, decoration: InputDecoration(labelText: "Contraseña")),
            SizedBox(height: 20),
            ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Guardar"))
          ],
        ),
      ),
    );
  }
}
