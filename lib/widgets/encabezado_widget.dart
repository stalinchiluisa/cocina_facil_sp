import 'package:material_ui/material_ui.dart';

class EncabezadoWidget extends StatelessWidget {
  const EncabezadoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF183E30), Color(0xFF397D55)],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DESCUBRE NUEVOS SABORES',
                  style: TextStyle(
                    color: Color(0xFFB9DFC5),
                    fontSize: 11,
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '¿Qué cocinamos hoy?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Encuentra inspiración para tu próxima comida.',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.restaurant_menu, size: 55, color: Color(0xFFB9DFC5)),
        ],
      ),
    );
  }
}
