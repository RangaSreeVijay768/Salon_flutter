// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'records_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordsModels _$RecordsModelsFromJson(Map<String, dynamic> json) =>
    RecordsModels(
      message: json['message'] as String?,
      records: (json['records'] as List<dynamic>?)
          ?.map((e) => Records.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecordsModelsToJson(RecordsModels instance) =>
    <String, dynamic>{'message': instance.message, 'records': instance.records};

Records _$RecordsFromJson(Map<String, dynamic> json) => Records(
  customer: json['customer'] == null
      ? null
      : Customer.fromJson(json['customer'] as Map<String, dynamic>),
  service: (json['service'] as List<dynamic>?)
      ?.map((e) => Service.fromJson(e as Map<String, dynamic>))
      .toList(),
  employee: (json['employee'] as List<dynamic>?)
      ?.map((e) => Employee.fromJson(e as Map<String, dynamic>))
      .toList(),
  product: (json['product'] as List<dynamic>?)
      ?.map((e) => Products.fromJson(e as Map<String, dynamic>))
      .toList(),
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  amount: (json['amount'] as num?)?.toDouble(),
  paymentStatus: json['paymentStatus'] as String?,
  paymentType: json['paymentType'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  createdBy: json['createdBy'] == null
      ? null
      : CreatedBy.fromJson(json['createdBy'] as Map<String, dynamic>),
  id: json['id'] as String?,
);

Map<String, dynamic> _$RecordsToJson(Records instance) => <String, dynamic>{
  'customer': instance.customer,
  'service': instance.service,
  'employee': instance.employee,
  'product': instance.product,
  'date': instance.date?.toIso8601String(),
  'amount': instance.amount,
  'paymentStatus': instance.paymentStatus,
  'paymentType': instance.paymentType,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'createdBy': instance.createdBy,
  'id': instance.id,
};

Customer _$CustomerFromJson(Map<String, dynamic> json) => Customer(
  name: json['name'] as String?,
  contact: json['contact'] as String?,
  id: json['id'] as String?,
);

Map<String, dynamic> _$CustomerToJson(Customer instance) => <String, dynamic>{
  'name': instance.name,
  'contact': instance.contact,
  'id': instance.id,
};

Service _$ServiceFromJson(Map<String, dynamic> json) => Service(
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toInt(),
  id: json['id'] as String?,
);

Map<String, dynamic> _$ServiceToJson(Service instance) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  'id': instance.id,
};

Employee _$EmployeeFromJson(Map<String, dynamic> json) => Employee(
  name: json['name'] as String?,
  role: json['role'] as String?,
  id: json['id'] as String?,
);

Map<String, dynamic> _$EmployeeToJson(Employee instance) => <String, dynamic>{
  'name': instance.name,
  'role': instance.role,
  'id': instance.id,
};

CreatedBy _$CreatedByFromJson(Map<String, dynamic> json) => CreatedBy(
  name: json['name'] as String?,
  email: json['email'] as String?,
  role: json['role'],
  id: json['id'] as String?,
);

Map<String, dynamic> _$CreatedByToJson(CreatedBy instance) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'role': instance.role,
  'id': instance.id,
};
