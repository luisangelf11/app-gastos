import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  // Dentro de tu 'HelpScreen'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Ayuda y soporte",
          style: TextStyle(
            color: Colors.blueAccent,
            fontWeight: FontWeight.w500,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.blueAccent),
        backgroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFFF3F3F3),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: Center(
            child: Column(
              children: [
                ClipOval(
                  child: Image.asset(
                    "assets/img/help.gif",
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  "🤝 Ayuda y Soporte",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "¡Estamos aquí para asistirte! Queremos asegurarnos de que tengas la mejor experiencia usando [Nombre de tu App]. Si tienes preguntas, enfrentas algún problema técnico o necesitas orientación, consulta los recursos a continuación.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),

                const Divider(height: 40, thickness: 1),

                const Text(
                  "❓ Preguntas Frecuentes (FAQ)",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Antes de contactarnos, revisa nuestra sección de Preguntas Frecuentes. Aquí encontrarás respuestas rápidas a los problemas más comunes.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left:16.0, right: 16.0),
                    child: Text(
                      "Ir a Preguntas Frecuentes",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                const Divider(height: 40, thickness: 1),

                const Text(
                  "📞 Contacto Directo y Asistencia Técnica",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                Card(
                  elevation: 2,
                  color: Colors.white,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.email,
                          color: Colors.blueAccent,
                        ),
                        title: const Text("Correo Electrónico"),
                        subtitle: const Text("soporte@mi-app.com"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.support_agent,
                          color: Colors.blueAccent,
                        ),
                        title: const Text("Formulario de Soporte"),
                        subtitle: const Text("Envía una consulta rápida"),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "⏳ Horario de Soporte: Nuestro equipo responde correos de Lunes a Viernes, de 9:00 AM a 5:00 PM (hora local). Intentaremos responderte en un plazo de 24 horas hábiles.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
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
