import 'package:flutter/material.dart';

import '../models/models.dart';
import 'screens.dart';


class LoanCalculator extends StatefulWidget {
  @override
  _LoanCalculatorState createState() => _LoanCalculatorState();
}

class _LoanCalculatorState extends State<LoanCalculator> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController(text: '5000');
  final _rateController = TextEditingController(text: '8');
  final _monthsController = TextEditingController(text: '6');
  
  bool _isBiweekly = false;
  LoanModel? _loanResult;

  @override
  void initState() {
    super.initState();
    _calculateLoan();
  }

  void _calculateLoan() {
    if (_formKey.currentState?.validate() ?? false) {
      final amount = double.tryParse(_amountController.text) ?? 0;
      final monthlyRate = (double.tryParse(_rateController.text) ?? 0) / 100;
      final months = int.tryParse(_monthsController.text) ?? 0;

      setState(() {
        _loanResult = LoanModel(
          amount: amount,
          monthlyRate: monthlyRate,
          months: months,
          isBiweekly: _isBiweekly,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_balance_wallet, size: 24),
            SizedBox(width: 8),
            Text(
              'DiDi Préstamos',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        backgroundColor: Color(0xFF00A6E8),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Header tipo DiDi
              _buildHeader(),
              SizedBox(height: 20),
              
              // Card de formulario
              _buildInputForm(),
              SizedBox(height: 20),
              
              // Resultados
              if (_loanResult != null) _buildResults(),
              
              // Tabla de amortización
              if (_loanResult != null) 
                _buildPaymentScheduleButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF00A6E8),
            Color(0xFF0088CC),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.rocket_launch,
            size: 40,
            color: Colors.white,
          ),
          SizedBox(height: 10),
          Text(
            'Cotizador Instantáneo',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Calcula tu préstamo en segundos',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputForm() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Configura tu préstamo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00A6E8),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _amountController,
              decoration: InputDecoration(
                labelText: 'Monto del préstamo',
                prefixText: '\$',
                prefixStyle: TextStyle(
                  color: Color(0xFF00A6E8),
                  fontWeight: FontWeight.bold,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A6E8)),
                  borderRadius: BorderRadius.circular(8),
                ),
                labelStyle: TextStyle(color: Colors.grey[600]),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Ingresa un monto';
                if (double.tryParse(value!) == null) return 'Monto inválido';
                return null;
              },
              onChanged: (value) => _calculateLoan(),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _rateController,
              decoration: InputDecoration(
                labelText: 'Tasa de interés mensual',
                suffixText: '%',
                suffixStyle: TextStyle(
                  color: Color(0xFF00A6E8),
                  fontWeight: FontWeight.bold,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A6E8)),
                  borderRadius: BorderRadius.circular(8),
                ),
                labelStyle: TextStyle(color: Colors.grey[600]),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Ingresa una tasa';
                if (double.tryParse(value!) == null) return 'Tasa inválida';
                return null;
              },
              onChanged: (value) => _calculateLoan(),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _monthsController,
              decoration: InputDecoration(
                labelText: 'Plazo en meses',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A6E8)),
                  borderRadius: BorderRadius.circular(8),
                ),
                labelStyle: TextStyle(color: Colors.grey[600]),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Ingresa el plazo';
                if (int.tryParse(value!) == null) return 'Plazo inválido';
                return null;
              },
              onChanged: (value) => _calculateLoan(),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFE8F7FF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xFF00A6E8).withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Color(0xFF00A6E8)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Frecuencia de pagos',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0088CC),
                      ),
                    ),
                  ),
                  Switch(
                    value: _isBiweekly,
                    onChanged: (value) {
                      setState(() {
                        _isBiweekly = value;
                        _calculateLoan();
                      });
                    },
                    activeColor: Color(0xFF00A6E8),
                    activeTrackColor: Color(0xFF66D1FF),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    final loan = _loanResult!;
    final payment = loan.calculatePayment();
    final totalPayment = loan.totalPayment;
    final totalInterest = loan.totalInterest;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.pie_chart, color: Color(0xFF00A6E8)),
                SizedBox(width: 8),
                Text(
                  'RESUMEN DE TU PRÉSTAMO',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00A6E8),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildResultRow(
              'Pago ${_isBiweekly ? 'quincenal' : 'mensual'}:',
              '\$${payment.toStringAsFixed(2)}',
              Icons.payment,
            ),
            _buildResultRow(
              'Total a pagar:',
              '\$${totalPayment.toStringAsFixed(2)}',
              Icons.attach_money,
            ),
            _buildResultRow(
              'Intereses totales:',
              '\$${totalInterest.toStringAsFixed(2)}',
              Icons.trending_up,
            ),
            _buildResultRow(
              'Número de pagos:',
              '${loan.totalPayments}',
              Icons.format_list_numbered,
            ),
            Divider(height: 20),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'CAT: ${(loan.monthlyRate * 12 * 100).toStringAsFixed(1)}% anual',
                      style: TextStyle(
                        color: Colors.orange[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF00A6E8), size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF0088CC),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentScheduleButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(Icons.table_chart, size: 24),
        label: Text(
          'VER TABLA DE AMORTIZACIÓN COMPLETA',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PaymentScheduleScreen(loan: _loanResult!),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF00A6E8),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _rateController.dispose();
    _monthsController.dispose();
    super.dispose();
  }
}