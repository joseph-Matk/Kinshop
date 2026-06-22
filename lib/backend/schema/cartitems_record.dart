import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartitemsRecord extends FirestoreRecord {
  CartitemsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "selected_size" field.
  String? _selectedSize;
  String get selectedSize => _selectedSize ?? '';
  bool hasSelectedSize() => _selectedSize != null;

  // "selected_color" field.
  String? _selectedColor;
  String get selectedColor => _selectedColor ?? '';
  bool hasSelectedColor() => _selectedColor != null;

  // "price_at_time" field.
  double? _priceAtTime;
  double get priceAtTime => _priceAtTime ?? 0.0;
  bool hasPriceAtTime() => _priceAtTime != null;

  // "subtotal" field.
  double? _subtotal;
  double get subtotal => _subtotal ?? 0.0;
  bool hasSubtotal() => _subtotal != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "inventory_image" field.
  String? _inventoryImage;
  String get inventoryImage => _inventoryImage ?? '';
  bool hasInventoryImage() => _inventoryImage != null;

  // "inventory_name" field.
  String? _inventoryName;
  String get inventoryName => _inventoryName ?? '';
  bool hasInventoryName() => _inventoryName != null;

  // "buyers_ref" field.
  DocumentReference? _buyersRef;
  DocumentReference? get buyersRef => _buyersRef;
  bool hasBuyersRef() => _buyersRef != null;

  // "is_ordered" field.
  bool? _isOrdered;
  bool get isOrdered => _isOrdered ?? false;
  bool hasIsOrdered() => _isOrdered != null;

  // "delivery_note" field.
  String? _deliveryNote;
  String get deliveryNote => _deliveryNote ?? '';
  bool hasDeliveryNote() => _deliveryNote != null;

  // "time" field.
  DateTime? _time;
  DateTime? get time => _time;
  bool hasTime() => _time != null;

  void _initializeFields() {
    _quantity = castToType<int>(snapshotData['quantity']);
    _selectedSize = snapshotData['selected_size'] as String?;
    _selectedColor = snapshotData['selected_color'] as String?;
    _priceAtTime = castToType<double>(snapshotData['price_at_time']);
    _subtotal = castToType<double>(snapshotData['subtotal']);
    _date = snapshotData['date'] as DateTime?;
    _inventoryImage = snapshotData['inventory_image'] as String?;
    _inventoryName = snapshotData['inventory_name'] as String?;
    _buyersRef = snapshotData['buyers_ref'] as DocumentReference?;
    _isOrdered = snapshotData['is_ordered'] as bool?;
    _deliveryNote = snapshotData['delivery_note'] as String?;
    _time = snapshotData['time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cartitems');

  static Stream<CartitemsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CartitemsRecord.fromSnapshot(s));

  static Future<CartitemsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CartitemsRecord.fromSnapshot(s));

  static CartitemsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CartitemsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CartitemsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CartitemsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CartitemsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CartitemsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCartitemsRecordData({
  int? quantity,
  String? selectedSize,
  String? selectedColor,
  double? priceAtTime,
  double? subtotal,
  DateTime? date,
  String? inventoryImage,
  String? inventoryName,
  DocumentReference? buyersRef,
  bool? isOrdered,
  String? deliveryNote,
  DateTime? time,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'quantity': quantity,
      'selected_size': selectedSize,
      'selected_color': selectedColor,
      'price_at_time': priceAtTime,
      'subtotal': subtotal,
      'date': date,
      'inventory_image': inventoryImage,
      'inventory_name': inventoryName,
      'buyers_ref': buyersRef,
      'is_ordered': isOrdered,
      'delivery_note': deliveryNote,
      'time': time,
    }.withoutNulls,
  );

  return firestoreData;
}

class CartitemsRecordDocumentEquality implements Equality<CartitemsRecord> {
  const CartitemsRecordDocumentEquality();

  @override
  bool equals(CartitemsRecord? e1, CartitemsRecord? e2) {
    return e1?.quantity == e2?.quantity &&
        e1?.selectedSize == e2?.selectedSize &&
        e1?.selectedColor == e2?.selectedColor &&
        e1?.priceAtTime == e2?.priceAtTime &&
        e1?.subtotal == e2?.subtotal &&
        e1?.date == e2?.date &&
        e1?.inventoryImage == e2?.inventoryImage &&
        e1?.inventoryName == e2?.inventoryName &&
        e1?.buyersRef == e2?.buyersRef &&
        e1?.isOrdered == e2?.isOrdered &&
        e1?.deliveryNote == e2?.deliveryNote &&
        e1?.time == e2?.time;
  }

  @override
  int hash(CartitemsRecord? e) => const ListEquality().hash([
        e?.quantity,
        e?.selectedSize,
        e?.selectedColor,
        e?.priceAtTime,
        e?.subtotal,
        e?.date,
        e?.inventoryImage,
        e?.inventoryName,
        e?.buyersRef,
        e?.isOrdered,
        e?.deliveryNote,
        e?.time
      ]);

  @override
  bool isValidKey(Object? o) => o is CartitemsRecord;
}
