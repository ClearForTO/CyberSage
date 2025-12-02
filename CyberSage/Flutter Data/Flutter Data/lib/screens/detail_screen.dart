import 'package:flutter/material.dart';
import '../models/risk_data.dart';

class DetailScreen extends StatelessWidget {
  final RiskData risk;

  const DetailScreen({super.key, required this.risk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(risk.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0F23),
              Color(0xFF1A1A3E),
              Color(0xFF4C1D95),
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
          children: [
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: risk.color.withOpacity(0.2),
                  border: Border.all(color: risk.color, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: risk.color.withOpacity(0.6),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Icon(risk.icon, color: risk.color, size: 60),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFF1a1f4b).withOpacity(0.6),
                border: Border.all(color: risk.color.withOpacity(0.3), width: 1),
              ),
              padding: const EdgeInsets.all(16),
              child: Text(
                risk.content,
                style: TextStyle(
                  color: Colors.grey[200],
                  fontSize: 15,
                  height: 1.8,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}