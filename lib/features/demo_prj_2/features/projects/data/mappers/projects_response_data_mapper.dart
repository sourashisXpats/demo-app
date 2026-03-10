import 'package:flutter_demo/features/demo_prj_2/features/projects/domain/entities/project_entity.dart';
import '../models/projects_response_data_model.dart';

extension ProjectsResponseDataMapper on ProjectsResponseDataModel {
  ProjectEntity toProjectEntity() => ProjectEntity(
        id: id ?? 0,
        projectName: projectName ?? "",
        icon: icon ?? "",
        iconColor: iconColor ?? "",
        price: price ?? 0,
        statusList: statusList?.map((s) => s.toStatusEntity()).toList(),
        invoices: invoices?.map((i) => i.toInvoicesEntity()).toList(),
      );
}

extension StatusListMapper on StatusList {
  StatusEntity toStatusEntity() => StatusEntity(
        status: status ?? "",
        color: color ?? "",
      );
}

extension InvoiceMapper on Invoice {
  InvoicesEntity toInvoicesEntity() => InvoicesEntity(
        invoiceNumber: invoiceNumber ?? "",
        dueDate: dueDate ?? "",
        amount: amount ?? 0,
        status: status ?? "",
        statusColor: statusColor ?? "",
      );
}