import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InventoryRecord extends FirestoreRecord {
  InventoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "inventory_name" field.
  String? _inventoryName;
  String get inventoryName => _inventoryName ?? '';
  bool hasInventoryName() => _inventoryName != null;

  // "inventory_price" field.
  double? _inventoryPrice;
  double get inventoryPrice => _inventoryPrice ?? 0.0;
  bool hasInventoryPrice() => _inventoryPrice != null;

  // "inventory_description" field.
  String? _inventoryDescription;
  String get inventoryDescription => _inventoryDescription ?? '';
  bool hasInventoryDescription() => _inventoryDescription != null;

  // "size_option" field.
  List<String>? _sizeOption;
  List<String> get sizeOption => _sizeOption ?? const [];
  bool hasSizeOption() => _sizeOption != null;

  // "color_option" field.
  List<String>? _colorOption;
  List<String> get colorOption => _colorOption ?? const [];
  bool hasColorOption() => _colorOption != null;

  // "inentory_price1" field.
  double? _inentoryPrice1;
  double get inentoryPrice1 => _inentoryPrice1 ?? 0.0;
  bool hasInentoryPrice1() => _inentoryPrice1 != null;

  // "statut" field.
  bool? _statut;
  bool get statut => _statut ?? false;
  bool hasStatut() => _statut != null;

  // "categorie" field.
  String? _categorie;
  String get categorie => _categorie ?? '';
  bool hasCategorie() => _categorie != null;

  // "tags" field.
  List<String>? _tags;
  List<String> get tags => _tags ?? const [];
  bool hasTags() => _tags != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  void _initializeFields() {
    _inventoryName = snapshotData['inventory_name'] as String?;
    _inventoryPrice = castToType<double>(snapshotData['inventory_price']);
    _inventoryDescription = snapshotData['inventory_description'] as String?;
    _sizeOption = getDataList(snapshotData['size_option']);
    _colorOption = getDataList(snapshotData['color_option']);
    _inentoryPrice1 = castToType<double>(snapshotData['inentory_price1']);
    _statut = snapshotData['statut'] as bool?;
    _categorie = snapshotData['categorie'] as String?;
    _tags = getDataList(snapshotData['tags']);
    _image = snapshotData['image'] as String?;
    _images = getDataList(snapshotData['images']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('inventory');

  static Stream<InventoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InventoryRecord.fromSnapshot(s));

  static Future<InventoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => InventoryRecord.fromSnapshot(s));

  static InventoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InventoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InventoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InventoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InventoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InventoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInventoryRecordData({
  String? inventoryName,
  double? inventoryPrice,
  String? inventoryDescription,
  double? inentoryPrice1,
  bool? statut,
  String? categorie,
  String? image,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'inventory_name': inventoryName,
      'inventory_price': inventoryPrice,
      'inventory_description': inventoryDescription,
      'inentory_price1': inentoryPrice1,
      'statut': statut,
      'categorie': categorie,
      'image': image,
    }.withoutNulls,
  );

  return firestoreData;
}

class InventoryRecordDocumentEquality implements Equality<InventoryRecord> {
  const InventoryRecordDocumentEquality();

  @override
  bool equals(InventoryRecord? e1, InventoryRecord? e2) {
    const listEquality = ListEquality();
    return e1?.inventoryName == e2?.inventoryName &&
        e1?.inventoryPrice == e2?.inventoryPrice &&
        e1?.inventoryDescription == e2?.inventoryDescription &&
        listEquality.equals(e1?.sizeOption, e2?.sizeOption) &&
        listEquality.equals(e1?.colorOption, e2?.colorOption) &&
        e1?.inentoryPrice1 == e2?.inentoryPrice1 &&
        e1?.statut == e2?.statut &&
        e1?.categorie == e2?.categorie &&
        listEquality.equals(e1?.tags, e2?.tags) &&
        e1?.image == e2?.image &&
        listEquality.equals(e1?.images, e2?.images);
  }

  @override
  int hash(InventoryRecord? e) => const ListEquality().hash([
        e?.inventoryName,
        e?.inventoryPrice,
        e?.inventoryDescription,
        e?.sizeOption,
        e?.colorOption,
        e?.inentoryPrice1,
        e?.statut,
        e?.categorie,
        e?.tags,
        e?.image,
        e?.images
      ]);

  @override
  bool isValidKey(Object? o) => o is InventoryRecord;
}
