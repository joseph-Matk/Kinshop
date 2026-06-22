import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrdersRecord extends FirestoreRecord {
  OrdersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "buyer" field.
  DocumentReference? _buyer;
  DocumentReference? get buyer => _buyer;
  bool hasBuyer() => _buyer != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "note_buyer" field.
  String? _noteBuyer;
  String get noteBuyer => _noteBuyer ?? '';
  bool hasNoteBuyer() => _noteBuyer != null;

  // "number_phone" field.
  String? _numberPhone;
  String get numberPhone => _numberPhone ?? '';
  bool hasNumberPhone() => _numberPhone != null;

  // "time" field.
  DateTime? _time;
  DateTime? get time => _time;
  bool hasTime() => _time != null;

  // "total_price" field.
  double? _totalPrice;
  double get totalPrice => _totalPrice ?? 0.0;
  bool hasTotalPrice() => _totalPrice != null;

  // "order_total" field.
  double? _orderTotal;
  double get orderTotal => _orderTotal ?? 0.0;
  bool hasOrderTotal() => _orderTotal != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "name_town" field.
  String? _nameTown;
  String get nameTown => _nameTown ?? '';
  bool hasNameTown() => _nameTown != null;

  // "name_street" field.
  String? _nameStreet;
  String get nameStreet => _nameStreet ?? '';
  bool hasNameStreet() => _nameStreet != null;

  // "name_part" field.
  String? _namePart;
  String get namePart => _namePart ?? '';
  bool hasNamePart() => _namePart != null;

  // "quartier" field.
  String? _quartier;
  String get quartier => _quartier ?? '';
  bool hasQuartier() => _quartier != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  void _initializeFields() {
    _buyer = snapshotData['buyer'] as DocumentReference?;
    _date = snapshotData['date'] as DateTime?;
    _noteBuyer = snapshotData['note_buyer'] as String?;
    _numberPhone = snapshotData['number_phone'] as String?;
    _time = snapshotData['time'] as DateTime?;
    _totalPrice = castToType<double>(snapshotData['total_price']);
    _orderTotal = castToType<double>(snapshotData['order_total']);
    _statut = snapshotData['statut'] as String?;
    _nameTown = snapshotData['name_town'] as String?;
    _nameStreet = snapshotData['name_street'] as String?;
    _namePart = snapshotData['name_part'] as String?;
    _quartier = snapshotData['quartier'] as String?;
    _name = snapshotData['name'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('orders');

  static Stream<OrdersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrdersRecord.fromSnapshot(s));

  static Future<OrdersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OrdersRecord.fromSnapshot(s));

  static OrdersRecord fromSnapshot(DocumentSnapshot snapshot) => OrdersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrdersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrdersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrdersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrdersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrdersRecordData({
  DocumentReference? buyer,
  DateTime? date,
  String? noteBuyer,
  String? numberPhone,
  DateTime? time,
  double? totalPrice,
  double? orderTotal,
  String? statut,
  String? nameTown,
  String? nameStreet,
  String? namePart,
  String? quartier,
  String? name,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'buyer': buyer,
      'date': date,
      'note_buyer': noteBuyer,
      'number_phone': numberPhone,
      'time': time,
      'total_price': totalPrice,
      'order_total': orderTotal,
      'statut': statut,
      'name_town': nameTown,
      'name_street': nameStreet,
      'name_part': namePart,
      'quartier': quartier,
      'name': name,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrdersRecordDocumentEquality implements Equality<OrdersRecord> {
  const OrdersRecordDocumentEquality();

  @override
  bool equals(OrdersRecord? e1, OrdersRecord? e2) {
    return e1?.buyer == e2?.buyer &&
        e1?.date == e2?.date &&
        e1?.noteBuyer == e2?.noteBuyer &&
        e1?.numberPhone == e2?.numberPhone &&
        e1?.time == e2?.time &&
        e1?.totalPrice == e2?.totalPrice &&
        e1?.orderTotal == e2?.orderTotal &&
        e1?.statut == e2?.statut &&
        e1?.nameTown == e2?.nameTown &&
        e1?.nameStreet == e2?.nameStreet &&
        e1?.namePart == e2?.namePart &&
        e1?.quartier == e2?.quartier &&
        e1?.name == e2?.name;
  }

  @override
  int hash(OrdersRecord? e) => const ListEquality().hash([
        e?.buyer,
        e?.date,
        e?.noteBuyer,
        e?.numberPhone,
        e?.time,
        e?.totalPrice,
        e?.orderTotal,
        e?.statut,
        e?.nameTown,
        e?.nameStreet,
        e?.namePart,
        e?.quartier,
        e?.name
      ]);

  @override
  bool isValidKey(Object? o) => o is OrdersRecord;
}
