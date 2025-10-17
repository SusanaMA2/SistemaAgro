
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/bomba.dart';
import '../../services/supabase_service.dart';

class BombaController {
  final client = SupabaseService.client;

  Future<List<Bomba>> listarBombas({int? idUsuario}) async {
    var query = client.from('bomba').select();

    if (idUsuario != null) {
      query = query.eq('idUsuario', idUsuario);
    }

    final response = await query;
    return (response as List).map((e) => Bomba.fromJson(e)).toList();
  }

  Future<void> registrarBomba(Bomba bomba) async {
    await client.from('bomba').insert(bomba.toJson());
  }

  Future<void> editarBomba(int idBomba, Bomba bomba) async {
    await client.from('bomba').update(bomba.toJson()).eq('id', idBomba);
  }

  Future<void> eliminarBomba(int idBomba) async {
    await client.from('bomba').delete().eq('id', idBomba);
  }

  Future<void> activarBomba(int idBomba) async {
    await client.from('bomba').update({'estado': true}).eq('id', idBomba);
  }

  Future<void> desactivarBomba(int idBomba) async {
    await client.from('bomba').update({'estado': false}).eq('id', idBomba);
  }

  /*Future<bool> consultarEstado(int idBomba) async {
    final response = await client
        .from('bomba')
        .select('estado')
        .eq('id', idBomba)
        .single();
    return response['estado'] as bool;
  }*/

  Future<String> consultarEstado(int idBomba) async {
    final response =
    await client.from('bomba').select('estado').eq('id', idBomba).single();
    return response['estado'] as String;
  }
}
