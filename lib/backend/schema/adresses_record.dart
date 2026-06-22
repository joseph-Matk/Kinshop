import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AdressesRecord extends FirestoreRecord {
  AdressesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name_street" field.
  String? _nameStreet;
  String get nameStreet => _nameStreet ?? '';
  bool hasNameStreet() => _nameStreet != null;

  // "quartier" field.
  String? _quartier;
  String get quartier => _quartier ?? '';
  bool hasQuartier() => _quartier != null;

  // "number_part" field.
  String? _numberPart;
  String get numberPart => _numberPart ?? '';
  bool hasNumberPart() => _numberPart != null;

  // "refference" field.
  String? _refference;
  String get refference => _refference ?? '';
  bool hasRefference() => _refference != null;

  // "number_phone" field.
  String? _numberPhone;
  String get numberPhone => _numberPhone ?? '';
  bool hasNumberPhone() => _numberPhone != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "name_place" field.
  String? _namePlace;
  String get namePlace => _namePlace ?? '';
  bool hasNamePlace() => _namePlace != null;

  // "town" field.
  List<String>? _town;
  List<String> get town => _town ?? const [];
  bool hasTown() => _town != null;

  // "name_town" field.
  String? _nameTown;
  String get nameTown => _nameTown ?? '';
  bool hasNameTown() => _nameTown != null;

  void _initializeFields() {
    _nameStreet = snapshotData['name_street'] as String?;
    _quartier = snapshotData['quartier'] as String?;
    _numberPart = snapshotData['number_part'] as String?;
    _refference = snapshotData['refference'] as String?;
    _numberPhone = snapshotData['number_phone'] as String?;
    _user = snapshotData['user'] as DocumentReference?;
    _namePlace = snapshotData['name_place'] as String?;
    _town = getDataList(snapshotData['town']);
    _nameTown = snapshotData['name_town'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('adresses');

  static Stream<AdressesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AdressesRecord.fromSnapshot(s));

  static Future<AdressesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AdressesRecord.fromSnapshot(s));

  static AdressesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AdressesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AdressesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AdressesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AdressesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AdressesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAdressesRecordData({
  String? nameStreet,
  String? quartier,
  String? numberPart,
  String? refference,
  String? numberPhone,
  DocumentReference? user,
  String? namePlace,
  String? nameTown,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name_street': nameStreet,
      'quartier': quartier,
      'number_part': numberPart,
      'refference': refference,
      'number_phone': numberPhone,
      'user': user,
      'name_place': namePlace,
      'name_town': nameTown,
    }.withoutNulls,
  );

  return firestoreData;
}

class AdressesRecordDocumentEquality implements Equality<AdressesRecord> {
  const AdressesRecordDocumentEquality();

  @override
  bool equals(AdressesRecord? e1, AdressesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.nameStreet == e2?.nameStreet &&
        e1?.quartier == e2?.quartier &&
        e1?.numberPart == e2?.numberPart &&
        e1?.refference == e2?.refference &&
        e1?.numberPhone == e2?.numberPhone &&
        e1?.user == e2?.user &&
        e1?.namePlace == e2?.namePlace &&
        listEquality.equals(e1?.town, e2?.town) &&
        e1?.nameTown == e2?.nameTown;
  }

  @override
  int hash(AdressesRecord? e) => const ListEquality().hash([
        e?.nameStreet,
        e?.quartier,
        e?.numberPart,
        e?.refference,
        e?.numberPhone,
        e?.user,
        e?.namePlace,
        e?.town,
        e?.nameTown
      ]);

  @override
  bool isValidKey(Object? o) => o is AdressesRecord;
}
