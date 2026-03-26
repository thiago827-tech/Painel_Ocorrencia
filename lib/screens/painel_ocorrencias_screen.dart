import 'package:flutter/material.dart';
import '../models/ocorrencia.dart';
import 'detalhe_ocorrencia_screen.dart';

class PainelOcorrenciasScreen extends StatefulWidget {
  const PainelOcorrenciasScreen({Key? key}) : super(key: key);

  @override
  _PainelOcorrenciasScreenState createState() => _PainelOcorrenciasScreenState();
}

class _PainelOcorrenciasScreenState extends State<PainelOcorrenciasScreen> {

  final List<Ocorrencia> _ocorrencias = [
    Ocorrencia(
      id: '1',
      tipoAjuda: 'Resgate de barco',
      bairro: 'Centro',
      status: 'Pendente',
      descricao: 'Família ilhada no segundo andar da residência devido ao alagamento.',
    ),
    Ocorrencia(
      id: '2',
      tipoAjuda: 'Doação de Água',
      bairro: 'Jardim das Oliveiras',
      status: 'Pendente',
      descricao: 'Abrigo necessita de água potável para 50 pessoas com urgência.',
    ),
    Ocorrencia(
      id: '3',
      tipoAjuda: 'Medicamentos',
      bairro: 'Vila Esperança',
      status: 'Em atendimento',
      descricao: 'Necessidade de insulina para paciente idoso isolado.',
    ),
  ];

  void _atualizarTela() {
    setState(() {});
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Concluído':
        return Colors.green;
      case 'Em atendimento':
        return Colors.blue;
      default:
        return Colors.red;
    }
  }

  IconData _getIcon(String tipo) {
    if (tipo.contains('Água')) return Icons.water_drop;
    if (tipo.contains('Medicamentos')) return Icons.medical_services;
    if (tipo.contains('Resgate')) return Icons.directions_boat;
    return Icons.warning;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'PAINEL DE OCORRÊNCIAS',
          style: TextStyle(
            fontFamily: 'Roboto', // ou outra fonte
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.red,
      ),

      body: ListView.builder(
        itemCount: _ocorrencias.length,
        padding: const EdgeInsets.all(10),
        itemBuilder: (context, index) {
          final ocorrencia = _ocorrencias[index];
          final statusColor = _getStatusColor(ocorrencia.status);

          return InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetalheOcorrenciaScreen(
                    ocorrencia: ocorrencia,
                  ),
                ),
              );
              _atualizarTela();
            },

            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  )
                ],
              ),

              child: Row(
                children: [

                  // Ícone
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getIcon(ocorrencia.tipoAjuda),
                      color: statusColor,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Conteúdo
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          ocorrencia.tipoAjuda,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          ocorrencia.bairro,
                          style: TextStyle(color: Colors.grey[600]),
                        ),

                        const SizedBox(height: 8),

                        // Badge de status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            ocorrencia.status,
                            style: TextStyle(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey)
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}