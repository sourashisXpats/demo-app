import 'package:freezed_annotation/freezed_annotation.dart';

part 'projects_response_data_model.freezed.dart';
part 'projects_response_data_model.g.dart';

@freezed
abstract class ProjectsResponseDataModel with _$ProjectsResponseDataModel {
  const factory ProjectsResponseDataModel({
    @JsonKey(name: "id")
    int? id,
    @JsonKey(name: "projectName")
    String? projectName,
    @JsonKey(name: "icon")
    String? icon,
    @JsonKey(name: "iconColor")
    String? iconColor,
    @JsonKey(name: "price")
    int? price,
    @JsonKey(name: "statusList")
    List<StatusList>? statusList,
    @JsonKey(name: "invoices")
    List<Invoice>? invoices,
  }) = _ProjectsResponseDataModel;

  factory ProjectsResponseDataModel.fromJson(Map<String, dynamic> json) => _$ProjectsResponseDataModelFromJson(json);
}

@freezed
abstract class Invoice with _$Invoice {
  const factory Invoice({
    @JsonKey(name: "invoiceNumber")
    String? invoiceNumber,
    @JsonKey(name: "dueDate")
    String? dueDate,
    @JsonKey(name: "amount")
    int? amount,
    @JsonKey(name: "status")
    String? status,
    @JsonKey(name: "statusColor")
    String? statusColor,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);
}

@freezed
abstract class StatusList with _$StatusList {
  const factory StatusList({
    @JsonKey(name: "status")
    String? status,
    @JsonKey(name: "color")
    String? color,
  }) = _StatusList;

  factory StatusList.fromJson(Map<String, dynamic> json) => _$StatusListFromJson(json);
}


