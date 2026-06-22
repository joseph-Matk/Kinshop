import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "last_name" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  bool hasLastName() => _lastName != null;

  // "name_street" field.
  String? _nameStreet;
  String get nameStreet => _nameStreet ?? '';
  bool hasNameStreet() => _nameStreet != null;

  // "name_town" field.
  String? _nameTown;
  String get nameTown => _nameTown ?? '';
  bool hasNameTown() => _nameTown != null;

  // "quartier" field.
  String? _quartier;
  String get quartier => _quartier ?? '';
  bool hasQuartier() => _quartier != null;

  // "number_phone" field.
  String? _numberPhone;
  String get numberPhone => _numberPhone ?? '';
  bool hasNumberPhone() => _numberPhone != null;

  // "refference" field.
  String? _refference;
  String get refference => _refference ?? '';
  bool hasRefference() => _refference != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "number_part" field.
  String? _numberPart;
  String get numberPart => _numberPart ?? '';
  bool hasNumberPart() => _numberPart != null;

  // "fist_name" field.
  String? _fistName;
  String get fistName => _fistName ?? '';
  bool hasFistName() => _fistName != null;

  // "role_admin" field.
  bool? _roleAdmin;
  bool get roleAdmin => _roleAdmin ?? false;
  bool hasRoleAdmin() => _roleAdmin != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _lastName = snapshotData['last_name'] as String?;
    _nameStreet = snapshotData['name_street'] as String?;
    _nameTown = snapshotData['name_town'] as String?;
    _quartier = snapshotData['quartier'] as String?;
    _numberPhone = snapshotData['number_phone'] as String?;
    _refference = snapshotData['refference'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _numberPart = snapshotData['number_part'] as String?;
    _fistName = snapshotData['fist_name'] as String?;
    _roleAdmin = snapshotData['role_admin'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? uid,
  DateTime? createdTime,
  String? lastName,
  String? nameStreet,
  String? nameTown,
  String? quartier,
  String? numberPhone,
  String? refference,
  String? displayName,
  String? photoUrl,
  String? phoneNumber,
  String? numberPart,
  String? fistName,
  bool? roleAdmin,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'uid': uid,
      'created_time': createdTime,
      'last_name': lastName,
      'name_street': nameStreet,
      'name_town': nameTown,
      'quartier': quartier,
      'number_phone': numberPhone,
      'refference': refference,
      'display_name': displayName,
      'photo_url': photoUrl,
      'phone_number': phoneNumber,
      'number_part': numberPart,
      'fist_name': fistName,
      'role_admin': roleAdmin,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.lastName == e2?.lastName &&
        e1?.nameStreet == e2?.nameStreet &&
        e1?.nameTown == e2?.nameTown &&
        e1?.quartier == e2?.quartier &&
        e1?.numberPhone == e2?.numberPhone &&
        e1?.refference == e2?.refference &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.numberPart == e2?.numberPart &&
        e1?.fistName == e2?.fistName &&
        e1?.roleAdmin == e2?.roleAdmin;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.uid,
        e?.createdTime,
        e?.lastName,
        e?.nameStreet,
        e?.nameTown,
        e?.quartier,
        e?.numberPhone,
        e?.refference,
        e?.displayName,
        e?.photoUrl,
        e?.phoneNumber,
        e?.numberPart,
        e?.fistName,
        e?.roleAdmin
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
