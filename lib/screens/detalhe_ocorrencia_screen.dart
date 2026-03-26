import 'package:flutter/material.dart';
import '../models/ocorrencia.dart';

class DetalheOcorrenciaScreen extends StatefulWidget {
  final Ocorrencia ocorrencia;

  const DetalheOcorrenciaScreen({Key? key, required this.ocorrencia}) : super(key: key);

  @override
  _DetalheOcorrenciaScreenState createState() => _DetalheOcorrenciaScreenState();
}

class _DetalheOcorrenciaScreenState extends State<DetalheOcorrenciaScreen> {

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

  void _alterarStatus(String novoStatus) {
    setState(() {
      widget.ocorrencia.status = novoStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status atualizado para: $novoStatus'),
        backgroundColor: _getStatusColor(novoStatus),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(widget.ocorrencia.status);

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text('Detalhes da Ocorrência'),
        centerTitle: true,
        backgroundColor: Colors.red[700],
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔴 Card principal
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  )
                ],
              ),
              child: Row(
                children: [

                  // Ícone
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getIcon(widget.ocorrencia.tipoAjuda),
                      color: statusColor,
                      size: 32,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Infos principais
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.ocorrencia.tipoAjuda,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.ocorrencia.bairro,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 8),

                        // Badge status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            widget.ocorrencia.status,
                            style: TextStyle(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 📄 Descrição
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 6)
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Descrição da Situação',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.ocorrencia.descricao,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 🔘 Botões
            Column(
              children: [

                // Assumir atendimento
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.handshake),
                    label: const Text('Assumir Atendimento'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: widget.ocorrencia.status == 'Concluído'
                        ? null
                        : () => _alterarStatus('Em atendimento'),
                  ),
                ),

                const SizedBox(height: 12),

                // Concluir
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Marcar como Concluído'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: widget.ocorrencia.status == 'Concluído'
                        ? null
                        : () => _alterarStatus('Concluído'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}