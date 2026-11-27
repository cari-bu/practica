import 'package:flutter/material.dart';
import '../controllers/datos_personales_controller.dart';

class ScreenDatosPersonales extends StatefulWidget {
  final bool esModoOscuro;
  final ValueChanged<bool> onCambiarTema;

  const ScreenDatosPersonales({
    super.key,
    required this.esModoOscuro,
    required this.onCambiarTema,
  });

  @override
  State<ScreenDatosPersonales> createState() => _ScreenDatosPersonalesState();
}

class _ScreenDatosPersonalesState extends State<ScreenDatosPersonales> {
  final DatosPersonalesController _controller = DatosPersonalesController();

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();

  final List<String> _carreras = [
    'Desarrollo de Sistemas de Información.',
    'Enfermería Técnica.',
    'Producción Agropecuaria.',
    'Construcción Civil.',
    'Contabilidad.',
  ];

  String? _carreraSeleccionada;

  @override
  void initState() {
    super.initState();
    _cargarInformacionGuardada();
  }

  Future<void> _cargarInformacionGuardada() async {
    final datos = await _controller.cargarDatos();
    setState(() {
      _nombreController.text = datos['nombre'] ?? '';
      _edadController.text = datos['edad'] ?? '';
      final carreraGuardada = datos['carrera'];
      if (carreraGuardada != null && _carreras.contains(carreraGuardada)) {
        _carreraSeleccionada = carreraGuardada;
      } else {
        _carreraSeleccionada = null;
      }
    });
  }

  Future<void> _guardarFormulario() async {
    if (_nombreController.text.trim().isEmpty ||
        _edadController.text.trim().isEmpty ||
        _carreraSeleccionada == null) {
      _mostrarMensaje('Por favor, completa todos los campos.');
      return;
    }

    await _controller.guardarDatos(
      nombre: _nombreController.text.trim(),
      edad: _edadController.text.trim(),
      carrera: _carreraSeleccionada!,
    );

    _mostrarMensaje('Datos guardados correctamente.');
  }

  Future<void> _eliminarFormulario() async {
    await _controller.eliminarDatos();
    setState(() {
      _nombreController.clear();
      _edadController.clear();
      _carreraSeleccionada = null;
    });
    _mostrarMensaje('Datos eliminados.');
  }

  void _mostrarMensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(texto), duration: const Duration(seconds: 2)),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos Personales'),
        actions: [
          Row(
            children: [
              const Icon(Icons.dark_mode),
              Switch(
                value: widget.esModoOscuro,
                onChanged: widget.onCambiarTema,
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _edadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.cake),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _carreraSeleccionada,
                  isExpanded: true,
                  hint: const Text('Selecciona tu carrera profesional'),
                  items: _carreras.map((carrera) {
                    return DropdownMenuItem<String>(
                      value: carrera,
                      child: Text(carrera),
                    );
                  }).toList(),
                  onChanged: (valor) {
                    setState(() {
                      _carreraSeleccionada = valor;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _guardarFormulario,
              child: const Text('Guardar'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _eliminarFormulario,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                foregroundColor: Colors.white,
              ),
              child: const Text('Eliminar'),
            ),
          ],
        ),
      ),
    );
  }
}
