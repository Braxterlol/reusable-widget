import 'package:flutter/material.dart';
import '../widgets/atoms/custom_text.dart'; 
import '../widgets/molecules/action_buttom.dart'; 
import '../widgets/molecules/user_profile.dart';  

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HOLAAAAAAAAAAAAAAAAAAAA'),
        backgroundColor: const Color.fromARGB(255, 43, 197, 58),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomText(
                text: 'Perfiles de Usuarios',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 20),
              
              const UserProfile(
                userName: 'Bryam Ramos',
                userIcon: Icons.person,
                iconBackgroundColor: Colors.pink,
              ),
              const SizedBox(height: 15),

              const UserProfile(
                userName: 'Ali Lopez',
                userIcon: Icons.admin_panel_settings,
                iconBackgroundColor: Colors.purple,
              ),

              const Divider(height: 60, thickness: 1),

              const CustomText(
                text: 'Botones de Acción',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 20),

              ActionButton(
                text: 'Guardar',
                icon: Icons.save,
                backgroundColor: Colors.green.shade600,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Guardando...')),
                  );
                },
              ),
              const SizedBox(height: 15),
              ActionButton(
                text: 'Eliminar',
                icon: Icons.delete,
                backgroundColor: Colors.red.shade700,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Eliminando...')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}