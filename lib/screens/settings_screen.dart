import 'package:flutter/material.dart';
import 'form_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _returnData = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Column(
          children: [
            const Icon(Icons.settings, size: 80, color: Colors.blueGrey),
            const SizedBox(height: 20),

            Text(
              'Valor retornado: $_returnData',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FormScreen()),
                );

                if (result != null) {
                  setState(() {
                    _returnData = result;
                  });
                }
              },
              label: const Text('Open Form'),
              icon: const Icon(Icons.open_in_new),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              label: const Text('Regresar'),
              icon: const Icon(Icons.arrow_back),
            ),
          ],
        ),
      ),
    );
  }
}