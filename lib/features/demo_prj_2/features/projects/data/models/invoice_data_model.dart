import 'package:flutter/material.dart';

class InvoiceDataModel {
  final String invoiceNumber;
  final String dueDate;
  final double amount;
  final String status;
  final Color statusColor;

  InvoiceDataModel({
    required this.invoiceNumber,
    required this.dueDate,
    required this.amount,
    required this.status,
    required this.statusColor,
  });
}
