import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gastos_app/provider/auth_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _fullname = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  bool _isLoading = false;

  Future<void> _register() async {
    if (_username.text.isEmpty ||
        _password.text.isEmpty ||
        _fullname.text.isEmpty ||
        _confirmPassword.text.isEmpty) {
      Fluttertoast.showToast(msg: "No puedes dejar campos vacíos...");
      return;
    }

    if (_password.text != _confirmPassword.text) {
      Fluttertoast.showToast(msg: "Las contraseñas no coinciden...");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await context.read<AuthProvider>().register(
      _username.text,
      _password.text,
      _fullname.text,
    );
    setState(() {
      _isLoading = false;
      _confirmPassword.clear();
      _fullname.clear();
      _password.clear();
      _username.clear();
    });
    if (mounted) context.go("/login");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(62, 64, 195, 255),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.people, color: Colors.blue, size: 70),
                  ),
                ),
                const Text(
                  'Registrate Ahora',
                  style: TextStyle(
                    fontSize: 45,
                    fontWeight: FontWeight.w500,
                    color: Color(0xD2000000),
                  ),
                ),
                const Text(
                  "Crea tu cuenta con 4 simples pasos.",
                  style: TextStyle(color: Colors.blueGrey, fontSize: 16),
                ),
                const SizedBox(height: 30),
                Container(
                  padding: EdgeInsets.all(2.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: const Text(
                          "Nombre y Apellido:",
                          style: TextStyle(
                            color: Color(0xFF5E8CDB),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TextField(
                        controller: _fullname,
                        cursorColor: Colors.blueAccent,
                        decoration: InputDecoration(
                          labelText: 'Nombre y Apellido',
                          labelStyle: TextStyle(fontSize: 15),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              style: BorderStyle.solid,
                              color: Colors.grey,
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(
                              color: Colors.blue,
                              width: 2.0,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: Colors
                                  .grey
                                  .shade400, // Color deseado para el borde normal
                              width: 1.0,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: const Text(
                          "Usuario:",
                          style: TextStyle(
                            color: Color(0xFF5E8CDB),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TextField(
                        controller: _username,
                        cursorColor: Colors.blueAccent,
                        decoration: InputDecoration(
                          labelText: 'Usuario',
                          labelStyle: TextStyle(fontSize: 15),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              style: BorderStyle.solid,
                              color: Colors.grey,
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(
                              color: Colors.blue,
                              width: 2.0,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: Colors
                                  .grey
                                  .shade400, // Color deseado para el borde normal
                              width: 1.0,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: const Text(
                          "Contraseña:",
                          style: TextStyle(
                            color: Color(0xFF5E8CDB),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TextField(
                        controller: _password,
                        cursorColor: Colors.blueAccent,
                        decoration: InputDecoration(
                          labelStyle: TextStyle(fontSize: 15),
                          labelText: 'Contraseña',
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              style: BorderStyle.solid,
                              color: Colors.grey,
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(
                              color: Colors
                                  .blue, // Color al estar enfocado (ej. azul)
                              width: 2.0,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: Colors
                                  .grey
                                  .shade400, // Color deseado para el borde normal
                              width: 1.0,
                            ),
                          ),
                        ),
                        obscureText: true,
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: const Text(
                          "Confirmar contraseña:",
                          style: TextStyle(
                            color: Color(0xFF5E8CDB),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TextField(
                        controller: _confirmPassword,
                        cursorColor: Colors.blueAccent,
                        decoration: InputDecoration(
                          labelStyle: TextStyle(fontSize: 15),
                          labelText: 'Confirmar Contraseña',
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              style: BorderStyle.solid,
                              color: Colors.grey,
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(
                              color: Colors
                                  .blue, // Color al estar enfocado (ej. azul)
                              width: 2.0,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: Colors
                                  .grey
                                  .shade400, // Color deseado para el borde normal
                              width: 1.0,
                            ),
                          ),
                        ),
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _register,
                    icon: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : null,
                    label: Text(_isLoading ? 'Cargando...' : 'Crear cuenta'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: const Color.fromARGB(255, 64, 130, 230),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.go("/login"),
                  child: Text(
                    "¿Ya tienes una cuenta? Inicia sesión aquí",
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
