import 'package:flutter/material.dart';
import 'screens/painel_ocorrencias_screen.dart';

void main() {
  runApp(const SOSClimaApp());
}

class SOSClimaApp extends StatelessWidget {
  const SOSClimaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SOS Clima Rede Solidária',
      theme: ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const PainelOcorrenciasScreen(),
    );
  }
}