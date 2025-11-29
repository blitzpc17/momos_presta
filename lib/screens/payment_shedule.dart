import 'package:flutter/material.dart';

import '../models/models.dart';

class PaymentScheduleScreen extends StatelessWidget {
  final LoanModel loan;

  const PaymentScheduleScreen({Key? key, required this.loan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final schedule = loan.getPaymentSchedule();

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.table_chart, size: 24),
            SizedBox(width: 8),
            Text('Tabla de Amortización'),
          ],
        ),
        backgroundColor: Color(0xFF00A6E8),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Resumen superior
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF00A6E8),
                  Color(0xFF0088CC),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('Monto', '\$${loan.amount.toStringAsFixed(0)}'),
                _buildSummaryItem('Tasa', '${(loan.monthlyRate * 100).toStringAsFixed(1)}%'),
                _buildSummaryItem('Total', '\$${loan.totalPayment.toStringAsFixed(0)}'),
              ],
            ),
          ),
          
          // Header de la tabla
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Color(0xFF00A6E8).withOpacity(0.1),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    'Pago',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00A6E8),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Cuota',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00A6E8),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Capital',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00A6E8),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Interés',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00A6E8),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Saldo',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00A6E8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Lista de pagos
          Expanded(
            child: ListView.builder(
              itemCount: schedule.length,
              itemBuilder: (context, index) {
                final payment = schedule[index];
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  decoration: BoxDecoration(
                    color: index % 2 == 0 ? Colors.white : Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(
                            payment.paymentNumber.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF0088CC),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '\$${payment.payment.toStringAsFixed(2)}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '\$${payment.principal.toStringAsFixed(2)}',
                            style: TextStyle(color: Colors.green[700]),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '\$${payment.interest.toStringAsFixed(2)}',
                            style: TextStyle(color: Colors.orange[700]),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '\$${payment.balance.toStringAsFixed(2)}',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}