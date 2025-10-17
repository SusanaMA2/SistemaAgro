class DispositivoTemp {
  final int? id;
  final String nombre; // actuador o sensor
  final String tipo; // humedad, valvula, etc.
  final String token;
  final int idDispositivo; // referencia a dispositivo

  DispositivoTemp({
    this.id,
    required this.nombre,
    required this.tipo,
    required this.token,
    required this.idDispositivo,
  });

  factory DispositivoTemp.fromJson(Map<String, dynamic> json) {
    return DispositivoTemp(
      id: json['id'],
      nombre: json['nombre'],
      tipo: json['tipo'],
      token: json['token'],
      idDispositivo: json['idDispositivo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'tipo': tipo,
      'token': token,
      'idDispositivo': idDispositivo,
    };
  }
}
