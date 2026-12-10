import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection equipos
class EquiposRecord extends FirestoreRecord {
  EquiposRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "ciudad" field.
  String? _ciudad;
  String get ciudad => _ciudad ?? '';
  bool hasCiudad() => _ciudad != null;

  // "capitan" field.
  String? _capitan;
  String get capitan => _capitan ?? '';
  bool hasCapitan() => _capitan != null;

  // "portero" field.
  String? _portero;
  String get portero => _portero ?? '';
  bool hasPortero() => _portero != null;

  // "cantidadMiembros" field.
  int? _cantidadMiembros;
  int get cantidadMiembros => _cantidadMiembros ?? 0;
  bool hasCantidadMiembros() => _cantidadMiembros != null;

  // "ownerId" field.
  String? _ownerId;
  String get ownerId => _ownerId ?? '';
  bool hasOwnerId() => _ownerId != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _ciudad = snapshotData['ciudad'] as String?;
    _capitan = snapshotData['capitan'] as String?;
    _portero = snapshotData['portero'] as String?;
    _cantidadMiembros = castToType<int>(snapshotData['cantidadMiembros']);
    _ownerId = snapshotData['ownerId'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('equipos');

  static Stream<EquiposRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EquiposRecord.fromSnapshot(s));

  static Future<EquiposRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EquiposRecord.fromSnapshot(s));

  static EquiposRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EquiposRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EquiposRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EquiposRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EquiposRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EquiposRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEquiposRecordData({
  String? nombre,
  String? ciudad,
  String? capitan,
  String? portero,
  int? cantidadMiembros,
  String? ownerId,
  DateTime? createdTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'ciudad': ciudad,
      'capitan': capitan,
      'portero': portero,
      'cantidadMiembros': cantidadMiembros,
      'ownerId': ownerId,
      'created_time': createdTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class EquiposRecordDocumentEquality implements Equality<EquiposRecord> {
  const EquiposRecordDocumentEquality();

  @override
  bool equals(EquiposRecord? e1, EquiposRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.ciudad == e2?.ciudad &&
        e1?.capitan == e2?.capitan &&
        e1?.portero == e2?.portero &&
        e1?.cantidadMiembros == e2?.cantidadMiembros &&
        e1?.ownerId == e2?.ownerId &&
        e1?.createdTime == e2?.createdTime;
  }

  @override
  int hash(EquiposRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.ciudad,
        e?.capitan,
        e?.portero,
        e?.cantidadMiembros,
        e?.ownerId,
        e?.createdTime
      ]);

  @override
  bool isValidKey(Object? o) => o is EquiposRecord;
}
