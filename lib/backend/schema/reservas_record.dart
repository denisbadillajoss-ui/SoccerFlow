import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection reservas
class ReservasRecord extends FirestoreRecord {
  ReservasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "canchaId" field.
  String? _canchaId;
  String get canchaId => _canchaId ?? '';
  bool hasCanchaId() => _canchaId != null;

  // "canchaNombre" field.
  String? _canchaNombre;
  String get canchaNombre => _canchaNombre ?? '';
  bool hasCanchaNombre() => _canchaNombre != null;

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "horaInicio" field.
  String? _horaInicio;
  String get horaInicio => _horaInicio ?? '';
  bool hasHoraInicio() => _horaInicio != null;

  // "horaFin" field.
  String? _horaFin;
  String get horaFin => _horaFin ?? '';
  bool hasHoraFin() => _horaFin != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  void _initializeFields() {
    _canchaId = snapshotData['canchaId'] as String?;
    _canchaNombre = snapshotData['canchaNombre'] as String?;
    _userId = snapshotData['userId'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _horaInicio = snapshotData['horaInicio'] as String?;
    _horaFin = snapshotData['horaFin'] as String?;
    _estado = snapshotData['estado'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reservas');

  static Stream<ReservasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReservasRecord.fromSnapshot(s));

  static Future<ReservasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReservasRecord.fromSnapshot(s));

  static ReservasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReservasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReservasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReservasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReservasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReservasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createReservasRecordData({
  String? canchaId,
  String? canchaNombre,
  String? userId,
  DateTime? fecha,
  String? horaInicio,
  String? horaFin,
  String? estado,
  DateTime? createdTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'canchaId': canchaId,
      'canchaNombre': canchaNombre,
      'userId': userId,
      'fecha': fecha,
      'horaInicio': horaInicio,
      'horaFin': horaFin,
      'estado': estado,
      'created_time': createdTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReservasRecordDocumentEquality implements Equality<ReservasRecord> {
  const ReservasRecordDocumentEquality();

  @override
  bool equals(ReservasRecord? e1, ReservasRecord? e2) {
    return e1?.canchaId == e2?.canchaId &&
        e1?.canchaNombre == e2?.canchaNombre &&
        e1?.userId == e2?.userId &&
        e1?.fecha == e2?.fecha &&
        e1?.horaInicio == e2?.horaInicio &&
        e1?.horaFin == e2?.horaFin &&
        e1?.estado == e2?.estado &&
        e1?.createdTime == e2?.createdTime;
  }

  @override
  int hash(ReservasRecord? e) => const ListEquality().hash([
        e?.canchaId,
        e?.canchaNombre,
        e?.userId,
        e?.fecha,
        e?.horaInicio,
        e?.horaFin,
        e?.estado,
        e?.createdTime
      ]);

  @override
  bool isValidKey(Object? o) => o is ReservasRecord;
}
