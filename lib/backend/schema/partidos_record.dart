import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PartidosRecord extends FirestoreRecord {
  PartidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  bool hasHora() => _hora != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "golesLocal" field.
  int? _golesLocal;
  int get golesLocal => _golesLocal ?? 0;
  bool hasGolesLocal() => _golesLocal != null;

  // "golesVisita" field.
  int? _golesVisita;
  int get golesVisita => _golesVisita ?? 0;
  bool hasGolesVisita() => _golesVisita != null;

  // "canchaRef" field.
  DocumentReference? _canchaRef;
  DocumentReference? get canchaRef => _canchaRef;
  bool hasCanchaRef() => _canchaRef != null;

  // "equipoLocalRef" field.
  DocumentReference? _equipoLocalRef;
  DocumentReference? get equipoLocalRef => _equipoLocalRef;
  bool hasEquipoLocalRef() => _equipoLocalRef != null;

  // "equipoVisitaRef" field.
  DocumentReference? _equipoVisitaRef;
  DocumentReference? get equipoVisitaRef => _equipoVisitaRef;
  bool hasEquipoVisitaRef() => _equipoVisitaRef != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  void _initializeFields() {
    _fecha = snapshotData['fecha'] as DateTime?;
    _hora = snapshotData['hora'] as String?;
    _estado = snapshotData['estado'] as String?;
    _golesLocal = castToType<int>(snapshotData['golesLocal']);
    _golesVisita = castToType<int>(snapshotData['golesVisita']);
    _canchaRef = snapshotData['canchaRef'] as DocumentReference?;
    _equipoLocalRef = snapshotData['equipoLocalRef'] as DocumentReference?;
    _equipoVisitaRef = snapshotData['equipoVisitaRef'] as DocumentReference?;
    _createdTime = snapshotData['created_time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('partidos');

  static Stream<PartidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PartidosRecord.fromSnapshot(s));

  static Future<PartidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PartidosRecord.fromSnapshot(s));

  static PartidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PartidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PartidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PartidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PartidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PartidosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPartidosRecordData({
  DateTime? fecha,
  String? hora,
  String? estado,
  int? golesLocal,
  int? golesVisita,
  DocumentReference? canchaRef,
  DocumentReference? equipoLocalRef,
  DocumentReference? equipoVisitaRef,
  DateTime? createdTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fecha': fecha,
      'hora': hora,
      'estado': estado,
      'golesLocal': golesLocal,
      'golesVisita': golesVisita,
      'canchaRef': canchaRef,
      'equipoLocalRef': equipoLocalRef,
      'equipoVisitaRef': equipoVisitaRef,
      'created_time': createdTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class PartidosRecordDocumentEquality implements Equality<PartidosRecord> {
  const PartidosRecordDocumentEquality();

  @override
  bool equals(PartidosRecord? e1, PartidosRecord? e2) {
    return e1?.fecha == e2?.fecha &&
        e1?.hora == e2?.hora &&
        e1?.estado == e2?.estado &&
        e1?.golesLocal == e2?.golesLocal &&
        e1?.golesVisita == e2?.golesVisita &&
        e1?.canchaRef == e2?.canchaRef &&
        e1?.equipoLocalRef == e2?.equipoLocalRef &&
        e1?.equipoVisitaRef == e2?.equipoVisitaRef &&
        e1?.createdTime == e2?.createdTime;
  }

  @override
  int hash(PartidosRecord? e) => const ListEquality().hash([
        e?.fecha,
        e?.hora,
        e?.estado,
        e?.golesLocal,
        e?.golesVisita,
        e?.canchaRef,
        e?.equipoLocalRef,
        e?.equipoVisitaRef,
        e?.createdTime
      ]);

  @override
  bool isValidKey(Object? o) => o is PartidosRecord;
}
