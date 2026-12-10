import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GaleriaRecord extends FirestoreRecord {
  GaleriaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  void _initializeFields() {
    _titulo = snapshotData['titulo'] as String?;
    _imagen = snapshotData['imagen'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('galeria');

  static Stream<GaleriaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GaleriaRecord.fromSnapshot(s));

  static Future<GaleriaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GaleriaRecord.fromSnapshot(s));

  static GaleriaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      GaleriaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GaleriaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GaleriaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GaleriaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GaleriaRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createGaleriaRecordData({
  String? titulo,
  String? imagen,
  String? descripcion,
  DateTime? createdTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titulo': titulo,
      'imagen': imagen,
      'descripcion': descripcion,
      'created_time': createdTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class GaleriaRecordDocumentEquality implements Equality<GaleriaRecord> {
  const GaleriaRecordDocumentEquality();

  @override
  bool equals(GaleriaRecord? e1, GaleriaRecord? e2) {
    return e1?.titulo == e2?.titulo &&
        e1?.imagen == e2?.imagen &&
        e1?.descripcion == e2?.descripcion &&
        e1?.createdTime == e2?.createdTime;
  }

  @override
  int hash(GaleriaRecord? e) => const ListEquality()
      .hash([e?.titulo, e?.imagen, e?.descripcion, e?.createdTime]);

  @override
  bool isValidKey(Object? o) => o is GaleriaRecord;
}
