import 'package:flutter/material.dart';
import 'invoice_data_model.dart';
import 'status_data_model.dart';

class ProjectDataModel {
  final String projectName;
  final IconData icon;
  final Color iconColor;
  final double price;
  final List<StatusDataModel> statusList;
  final List<InvoiceDataModel> invoices;

  ProjectDataModel({
    required this.projectName,
    required this.icon,
    required this.iconColor,
    required this.price,
    required this.statusList,
    List<InvoiceDataModel>? invoices,
  }) : invoices = invoices ?? [];
}
