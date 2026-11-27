import 'package:shared_preferences/shared_preferences.dart';

class DatosPersonalesController {
  static const String _keyNombre = 'nombre_estudiante';
  static const String _keyEdad = 'edad_estudiante';
  static const String _keyCarrera = 'carrera_estudiante';
  static const String _keyModoOscuro = 'modo_oscuro';

  // Guardar los datos en SharedPreferences
  Future<void> guardarDatos({
    required String nombre,
    required String edad,
    required String carrera,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNombre, nombre);
    await prefs.setString(_keyEdad, edad);
    await prefs.setString(_keyCarrera, carrera);
  }

  // Recuperar los datos guardados
  Future<Map<String, String>> cargarDatos() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'nombre': prefs.getString(_keyNombre) ?? '',
      'edad': prefs.getString(_keyEdad) ?? '',
      'carrera': prefs.getString(_keyCarrera) ?? '',
    };
  }

  // Eliminar los datos registrados
  Future<void> eliminarDatos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyNombre);
    await prefs.remove(_keyEdad);
    await prefs.remove(_keyCarrera);
  }

  // Guardar preferencia del modo oscuro
  Future<void> guardarModoOscuro(bool esOscuro) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyModoOscuro, esOscuro);
  }

  // Cargar preferencia del modo oscuro
  Future<bool> cargarModoOscuro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyModoOscuro) ?? false;
  }
}
