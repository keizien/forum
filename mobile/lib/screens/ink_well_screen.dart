import 'package:flutter/material.dart';

class InkWellTest extends StatefulWidget {
  const InkWellTest({super.key});

  @override
  State<InkWellTest> createState() => _InkWellTestState();
}

class _InkWellTestState extends State<InkWellTest> {
  void bt2ndScreen() {
    Navigator.pushNamed(context, '/2nd_screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InkWell', style: TextStyle(color: Colors.white)),
      ),
      backgroundColor: const Color(0xFFF1F1F1),
      body: Center(
        child: Container(
          width: 280,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F3F6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: bt2ndScreen,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF3A45D7),
                    border: Border.all(color: Colors.black45, width: 3),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.arrow_forward,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Appuyez sur l\'image afin d\'obtenir la signification du panneau',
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
      ),
    );
  }
}
