import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/nav_bar_soccer/nav_bar_soccer_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'detalles_equipos_widget.dart' show DetallesEquiposWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DetallesEquiposModel extends FlutterFlowModel<DetallesEquiposWidget> {
  ///  Local state fields for this page.

  List<EquiposRecord> datosEquipo = [];
  void addToDatosEquipo(EquiposRecord item) => datosEquipo.add(item);
  void removeFromDatosEquipo(EquiposRecord item) => datosEquipo.remove(item);
  void removeAtIndexFromDatosEquipo(int index) => datosEquipo.removeAt(index);
  void insertAtIndexInDatosEquipo(int index, EquiposRecord item) =>
      datosEquipo.insert(index, item);
  void updateDatosEquipoAtIndex(int index, Function(EquiposRecord) updateFn) =>
      datosEquipo[index] = updateFn(datosEquipo[index]);

  bool? encontrado = false;

  String? estado = 'Consultando el equipo…';

  ///  State fields for stateful widgets in this page.

  // Model for NavBarSoccer component.
  late NavBarSoccerModel navBarSoccerModel;

  @override
  void initState(BuildContext context) {
    navBarSoccerModel = createModel(context, () => NavBarSoccerModel());
  }

  @override
  void dispose() {
    navBarSoccerModel.dispose();
  }

  /// Action blocks.
  Future consultarEquipo(BuildContext context) async {
    List<EquiposRecord>? equiposConsultados;

    encontrado = false;
    updatePage(() {});
    estado =
        'Consultando el equipo… Si no se completa, revisá la conexión o los permisos y reintentá.';
    updatePage(() {});
    equiposConsultados = await queryEquiposRecordOnce();
    datosEquipo = [];
    updatePage(() {});
    for (int loop1Index = 0; loop1Index >= 0; loop1Index++) {
      final loop$1Items = equiposConsultados;
      if (loop$1Items == null || loop1Index >= loop$1Items.length) break;
      final currentLoop1Item = loop$1Items[loop1Index];
      if (currentLoop1Item.reference == widget!.equipoRef) {
        addToDatosEquipo(currentLoop1Item);
        updatePage(() {});
        encontrado = true;
        updatePage(() {});
        estado = '';
        updatePage(() {});
        break;
      }
    }
    if (widget!.equipoRef == null) {
      estado =
          'No se recibió un datosEquipo.first. Volvé a Equipos para elegir uno.';
      updatePage(() {});
    } else if (!encontrado!) {
      estado =
          'El equipo ya no está disponible. Volvé a Equipos para elegir otro.';
      updatePage(() {});
    }
  }
}
