import 'planet_data.dart';

int? planetIndexFromMessage(String message) {
  final index =
      int.tryParse(message) ?? _getPlanetIndexFromName(message.trim());
  return index >= 0 && index < planetList.length ? index : null;
}

// Deteksi planet dari nama mesh/material/node di solar-ar.glb.
int _getPlanetIndexFromName(String rawName) {
  final name = rawName.toLowerCase();
  // Nama mesh Bahasa Indonesia dari model profesional.
  if (name.contains('merkurius')) return 2;
  if (name.contains('venus')) return 3;
  if (name.contains('bumi') || name.contains('erath')) return 4;
  if (name.contains('bulan')) return 5;
  if (name.contains('mars')) return 6;
  if (name.contains('jupiter')) return 7;
  if (name.contains('saturnus')) return 8;
  if (name.contains('uranus')) return 9;
  if (name.contains('neptunus') ||
      name.contains('neptune') ||
      name.contains('neptune_25')) {
    return 10;
  }
  if (name.contains('mercury')) return 2;
  if (name.contains('earth')) return 4;
  if (name.contains('moon')) return 5;
  if (name.contains('saturn')) return 8;
  // Nama material/node Matahari
  if (name == 'sun' ||
      name.contains('matahari') ||
      name.contains('emisi') ||
      name.contains('solar')) {
    return 1;
  }
  return -1;
}
