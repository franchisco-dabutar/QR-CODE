import 'package:flutter/material.dart';
import 'package:qr_code/generate_qr_page.dart';
import 'package:qr_code/scan_qr_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF87CEEB).withOpacity(0.3),
              const Color(0xFFB0E0E6).withOpacity(0.2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.qr_code_rounded,
                      size: 80,
                      color: const Color(0xFF5B9BD5),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'QR Code',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C5F7A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Generate & Scan QR Code',
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color(0xFF4A7A9C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // Menu Cards
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      _buildMenuCard(
                        context,
                        title: 'Generate QR Code',
                        subtitle: 'Buat QR Code dari teks atau URL',
                        icon: Icons.create,
                        color: const Color(0xFF4FC3F7),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GenerateQRPage(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildMenuCard(
                        context,
                        title: 'Scan QR Code',
                        subtitle: 'Pindai QR Code menggunakan kamera',
                        icon: Icons.qr_code_scanner,
                        color: const Color(0xFF29B6F6),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ScanQRPage(),
                            ),
                          );
                        },
                      ),
                      const Spacer(),
                      // Footer
                      Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Text(
                          '© 2026 QR Code',
                          style: TextStyle(
                            color: const Color(0xFF4A7A9C).withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.2),
                color.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: color,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C5F7A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color(0xFF4A7A9C),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: const Color(0xFF4A7A9C).withOpacity(0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}