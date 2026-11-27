import 'package:flutter/material.dart';
import 'controllers/datos_personales_controller.dart';
import 'screem/screen_datos_personales.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final controller = DatosPersonalesController();
  final modoOscuroInicial = await controller.cargarModoOscuro();

  runApp(MyApp(modoOscuroInicial: modoOscuroInicial));
}

class MyApp extends StatefulWidget {
  final bool modoOscuroInicial;

  const MyApp({super.key, required this.modoOscuroInicial});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _esModoOscuro;
  final DatosPersonalesController _controller = DatosPersonalesController();

  @override
  void initState() {
    super.initState();
    _esModoOscuro = widget.modoOscuroInicial;
  }

  Future<void> _alternarModoOscuro(bool nuevoValor) async {
    setState(() {
      _esModoOscuro = nuevoValor;
    });
    await _controller.guardarModoOscuro(nuevoValor);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Persistencia de Datos',
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: _esModoOscuro ? ThemeMode.dark : ThemeMode.light,
      home: ScreenDatosPersonales(
        esModoOscuro: _esModoOscuro,
        onCambiarTema: _alternarModoOscuro,
      ),
    );
  }
}
