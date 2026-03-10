import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import '../models/projects_response_data_model.dart';
import '../models/project_data_model.dart';
import '../models/status_data_model.dart';
import '../models/invoice_data_model.dart';

extension ProjectsResponseToUi on ProjectsResponseDataModel {
  ProjectDataModel toProjectDataModel() {
    return ProjectDataModel(
      projectName: projectName ?? "",
      icon: _iconFromString(icon ?? ''),
      iconColor: _colorFromString(iconColor ?? ''),
      price: (price ?? 0).toDouble(),
      statusList: statusList
          ?.map((s) => StatusDataModel(status: s.status ?? '', color: _colorFromString(s.color ?? '')))
          .toList() ?? [],
      invoices: invoices
          ?.map((i) => InvoiceDataModel(
                invoiceNumber: i.invoiceNumber ?? '',
                dueDate: i.dueDate ?? '',
                amount: (i.amount ?? 0).toDouble(),
                status: i.status ?? '',
                statusColor: _colorFromString(i.statusColor ?? ''),
              ))
          .toList() ?? [],
    );
  }
}

IconData _iconFromString(String key) {
  switch (key) {
    case 'folder':
      return Icons.folder;
    case 'palette':
      return Icons.palette;
    case 'person':
      return Icons.person;
    case 'smartphone':
      return Icons.smartphone;
    case 'data_array':
      return Icons.data_array;
    default:
      return Icons.folder;
  }
}

Color _colorFromString(String key) {
  switch (key) {
    case 'primary':
      return AppColors.primary;
    case 'statusPurple':
      return AppColors.statusPurple;
    case 'statusError':
      return AppColors.statusError;
    case 'statusInfo':
      return AppColors.statusInfo;
    case 'statusSuccess':
      return AppColors.statusSuccess;
    case 'statusPending':
      return AppColors.statusPending;
    case 'textDisabled':
      return AppColors.textDisabled;
    default:
      return AppColors.textSecondary;
  }
}
