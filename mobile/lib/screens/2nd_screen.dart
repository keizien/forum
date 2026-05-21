import 'package:flutter/material.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InkWell', style: TextStyle(color: Colors.white)),
      ),
      backgroundColor: const Color(0xFFF1F1F1),
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F3F6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onLongPress: () => Navigator.pop(context),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info,
                      size: 16,
                      color: Color(0xFFE65743),
                    ),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Vous devez passer à droite',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFE65743),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Faites un longPress sur le texte en rouge pour réinitialiser',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF4B5BC9),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
