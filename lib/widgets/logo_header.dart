import 'package:flutter/material.dart';

class LogoHeader extends StatelessWidget {
  const LogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 'PusLine' besar dengan font yang artistik (gunakan font custom jika ada)
        const Text(
          'PusLine',
          style: TextStyle(
            fontFamily: 'Serif', // Ganti dengan font yang mirip jika ada
            fontSize: 60,
            color: Color(0xFF4C4C4C),
            fontWeight: FontWeight.w400,
          ),
        ),
        // 'PERPUSTAKAAN ONLINE' kecil di bawahnya
        Text(
          'PERPUSTAKAAN ONLINE',
          style: TextStyle(
            fontSize: 10,
            color: const Color(0xFF4C4C4C).withOpacity(0.8),
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}