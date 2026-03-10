// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_response_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectsResponseDataModel _$ProjectsResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    _ProjectsResponseDataModel(
      id: (json['id'] as num?)?.toInt(),
      projectName: json['projectName'] as String?,
      icon: json['icon'] as String?,
      iconColor: json['iconColor'] as String?,
      price: (json['price'] as num?)?.toInt(),
      statusList: (json['statusList'] as List<dynamic>?)
          ?.map((e) => StatusList.fromJson(e as Map<String, dynamic>))
          .toList(),
      invoices: (json['invoices'] as List<dynamic>?)
          ?.map((e) => Invoice.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProjectsResponseDataModelToJson(
        _ProjectsResponseDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectName': instance.projectName,
      'icon': instance.icon,
      'iconColor': instance.iconColor,
      'price': instance.price,
      'statusList': instance.statusList,
      'invoices': instance.invoices,
    };

_Invoice _$InvoiceFromJson(Map<String, dynamic> json) => _Invoice(
      invoiceNumber: json['invoiceNumber'] as String?,
      dueDate: json['dueDate'] as String?,
      amount: (json['amount'] as num?)?.toInt(),
      status: json['status'] as String?,
      statusColor: json['statusColor'] as String?,
    );

Map<String, dynamic> _$InvoiceToJson(_Invoice instance) => <String, dynamic>{
      'invoiceNumber': instance.invoiceNumber,
      'dueDate': instance.dueDate,
      'amount': instance.amount,
      'status': instance.status,
      'statusColor': instance.statusColor,
    };

_StatusList _$StatusListFromJson(Map<String, dynamic> json) => _StatusList(
      status: json['status'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$StatusListToJson(_StatusList instance) =>
    <String, dynamic>{
      'status': instance.status,
      'color': instance.color,
    };
