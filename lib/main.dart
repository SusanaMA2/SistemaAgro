import 'package:aplicacion_1/modules/bomba/bomba_list_screen.dart';
import 'package:aplicacion_1/modules/dispositivo/dispositivo_list_screen.dart';
import 'package:aplicacion_1/modules/dispositivoTemp/dispositivo_temp_list_screen.dart';
import 'package:flutter/material.dart';
import 'services/supabase_service.dart';
import 'modules/parcela/parcela_list_screen.dart';
import 'core/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.init();
  
  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agro App',
      theme: appTheme,
      home: const DispositivoTempListScreen(

      ),
    );
  }
}
