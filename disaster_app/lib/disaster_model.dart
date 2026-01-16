import 'package:flutter/material.dart';

class Disaster {
  final int? id;
  final String nama;
  final String level;
  final String deskripsi;
  final String instruksi;

  Disaster({
    this.id,
    required this.nama,
    required this.level,
    required this.deskripsi,
    required this.instruksi,
  });

  factory Disaster.fromJson(Map<String, dynamic> json) {
    return Disaster(
      id: json['id'],
      nama: json['nama_bencana'],
      level: json['level_bahaya'],
      deskripsi: json['deskripsi'],
      instruksi: json['instruksi'],
    );
  }

  Map<String, dynamic> toJson() => {
    'nama_bencana': nama,
    'level_bahaya': level,
    'deskripsi': deskripsi,
    'instruksi': instruksi,
  };
}

// Fungsi Helper untuk warna estetis
Color getDangerColor(String level) {
  switch (level.toLowerCase()) {
    case 'tinggi':
      return const Color(0xFFE53935); // Red
    case 'sedang':
      return const Color(0xFFFB8C00); // Orange
    case 'rendah':
      return const Color(0xFF43A047); // Green
    default:
      return const Color(0xFF546E7A); // Grey
  }
}
