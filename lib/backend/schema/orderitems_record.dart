import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrderitemsRecord extends FirestoreRecord {
  OrderitemsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "order_image" field.
  String? _orderImage;
  String get orderImage => _orderImage ?? '';
  bool hasOrderImage() => _orderImage != null;

  // "order_name" field.
  String? _orderName;
  String get orderName => _orderName ?? '';
  bool hasOrderName() => _orderName != null;

  // "order_size" field.
  String? _orderSize;
  String get orderSize => _orderSize ?? '';
  bool hasOrderSize() => _orderSize != null;

  // "order_color" field.
  String? _orderColor;
  String get orderColor => _orderColor ?? '';
  bool hasOrderColor() => _orderColor != null;

  // "order_price" field.
  double? _orderPrice;
  double get orderPrice => _orderPrice ?? 0.0;
  bool hasOrderPrice() => _orderPrice != null;

  // "order_qty" field.
  int? _orderQty;
  int get orderQty => _orderQty ?? 0;
  bool hasOrderQty() => _orderQty != null;

  // "order_ref" field.
  DocumentReference? _orderRef;
  DocumentReference? get orderRef => _orderRef;
  bool hasOrderRef() => _orderRef != null;

  void _initializeFields() {
    _orderImage = snapshotData['order_image'] as String?;
    _orderName = snapshotData['order_name'] as String?;
    _orderSize = snapshotData['order_size'] as String?;
    _orderColor = snapshotData['order_color'] as String?;
    _orderPrice = castToType<double>(snapshotData['order_price']);
    _orderQty = castToType<int>(snapshotData['order_qty']);
    _orderRef = snapshotData['order_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('orderitems');

  static Stream<OrderitemsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrderitemsRecord.fromSnapshot(s));

  static Future<OrderitemsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OrderitemsRecord.fromSnapshot(s));

  static OrderitemsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OrderitemsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrderitemsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrderitemsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrderitemsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrderitemsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrderitemsRecordData({
  String? orderImage,
  String? orderName,
  String? orderSize,
  String? orderColor,
  double? orderPrice,
  int? orderQty,
  DocumentReference? orderRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'order_image': orderImage,
      'order_name': orderName,
      'order_size': orderSize,
      'order_color': orderColor,
      'order_price': orderPrice,
      'order_qty': orderQty,
      'order_ref': orderRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrderitemsRecordDocumentEquality implements Equality<OrderitemsRecord> {
  const OrderitemsRecordDocumentEquality();

  @override
  bool equals(OrderitemsRecord? e1, OrderitemsRecord? e2) {
    return e1?.orderImage == e2?.orderImage &&
        e1?.orderName == e2?.orderName &&
        e1?.orderSize == e2?.orderSize &&
        e1?.orderColor == e2?.orderColor &&
        e1?.orderPrice == e2?.orderPrice &&
        e1?.orderQty == e2?.orderQty &&
        e1?.orderRef == e2?.orderRef;
  }

  @override
  int hash(OrderitemsRecord? e) => const ListEquality().hash([
        e?.orderImage,
        e?.orderName,
        e?.orderSize,
        e?.orderColor,
        e?.orderPrice,
        e?.orderQty,
        e?.orderRef
      ]);

  @override
  bool isValidKey(Object? o) => o is OrderitemsRecord;
}
