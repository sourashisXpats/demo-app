class ProjectEntity {
  int? id;
  String? projectName;
  String? icon;
  String? iconColor;
  int? price;
  List<StatusEntity>? statusList;
  List<InvoicesEntity>? invoices;

  ProjectEntity(
      {this.id,
        this.projectName,
        this.icon,
        this.iconColor,
        this.price,
        this.statusList,
        this.invoices});
}

class StatusEntity {
  String? status;
  String? color;

  StatusEntity({this.status, this.color});
}

class InvoicesEntity {
  String? invoiceNumber;
  String? dueDate;
  int? amount;
  String? status;
  String? statusColor;

  InvoicesEntity(
      {this.invoiceNumber,
        this.dueDate,
        this.amount,
        this.status,
        this.statusColor});
}
