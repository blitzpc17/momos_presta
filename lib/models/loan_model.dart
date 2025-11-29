import 'dart:math';

class LoanModel {
  final double amount;
  final double monthlyRate;
  final int months;
  final bool isBiweekly;
  
  LoanModel({
    required this.amount,
    required this.monthlyRate,
    required this.months,
    required this.isBiweekly,
  });

  double get periodicRate {
    return isBiweekly ? monthlyRate / 2 : monthlyRate;
  }

  int get totalPayments {
    return isBiweekly ? months * 2 : months;
  }

  // Fórmula de amortización
  double calculatePayment() {
    final rate = periodicRate;
    final n = totalPayments.toDouble();
    
    if (rate == 0) {
      return amount / n;
    }
    
    final factor = pow(1 + rate, n);
    return (amount * rate * factor) / (factor - 1);
  }

  double get totalPayment {
    return calculatePayment() * totalPayments;
  }

  double get totalInterest {
    return totalPayment - amount;
  }

  List<PaymentDetail> getPaymentSchedule() {
    final payment = calculatePayment();
    final rate = periodicRate;
    double balance = amount;
    final schedule = <PaymentDetail>[];

    for (int i = 1; i <= totalPayments; i++) {
      final interest = balance * rate;
      final principal = payment - interest;
      balance -= principal;

      schedule.add(PaymentDetail(
        paymentNumber: i,
        payment: payment,
        principal: principal,
        interest: interest,
        balance: balance > 0 ? balance : 0,
      ));
    }

    return schedule;
  }
}

class PaymentDetail {
  final int paymentNumber;
  final double payment;
  final double principal;
  final double interest;
  final double balance;

  PaymentDetail({
    required this.paymentNumber,
    required this.payment,
    required this.principal,
    required this.interest,
    required this.balance,
  });
}