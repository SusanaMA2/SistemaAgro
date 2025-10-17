import 'package:flutter/material.dart';
import '../../models/bomba.dart';
import 'sensor_controller.dart';

class BombaFormScreen extends StatefulWidget {
  final Bomba? bomba;
  const BombaFormScreen({super.key, this.bomba});

  @override
  State<BombaFormScreen> createState() => _BombaFormScreenState();
}

class _BombaFormScreenState extends State<BombaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final controller = BombaController();

  final tituloCtrl = TextEditingController();
  final modeloCtrl = TextEditingController();
  bool estado = false;

  @override
  void initState() {
    super.initState();
    if (widget.bomba != null) {
      tituloCtrl.text = widget.bomba!.titulo;
      modeloCtrl.text = widget.bomba!.modelo;
      estado = widget.bomba!.estado;
    }
  }

  Future<void> guardar() async {
    if (_formKey.currentState!.validate()) {
      final b = Bomba(
        titulo: tituloCtrl.text,
        modelo: modeloCtrl.text,
        fechaCreacion: DateTime.now(),
          estado: widget.bomba == null ? false : estado,
      );

      if (widget.bomba == null) {
        await controller.registrarBomba(b);
      } else {
        await controller.editarBomba(widget.bomba!.id!, b);
      }

      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        Text(widget.bomba == null ? 'Registrar Bomba' : 'Editar Bomba'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: tituloCtrl,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (v) => v!.isEmpty ? 'Campo requerido' : null,
            ),
            TextFormField(
              controller: modeloCtrl,
              decoration: const InputDecoration(labelText: 'Modelo'),
              validator: (v) => v!.isEmpty ? 'Campo requerido' : null,
            ),

            const SizedBox(height: 20),
            ElevatedButton(onPressed: guardar, child: const Text('Guardar')),
          ]),
        ),
      ),
    );
  }
}
