import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_language_selector.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/nav_bar_soccer/nav_bar_soccer_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'mi_equipo_widget.dart' show MiEquipoWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MiEquipoModel extends FlutterFlowModel<MiEquipoWidget> {
  ///  Local state fields for this page.

  bool tieneEquipo = false;

  bool? consultaCompleta = false;

  bool? perfilDisponible = false;

  bool? tieneReferencia = false;

  List<EquiposRecord> equipoActual = [];
  void addToEquipoActual(EquiposRecord item) => equipoActual.add(item);
  void removeFromEquipoActual(EquiposRecord item) => equipoActual.remove(item);
  void removeAtIndexFromEquipoActual(int index) => equipoActual.removeAt(index);
  void insertAtIndexInEquipoActual(int index, EquiposRecord item) =>
      equipoActual.insert(index, item);
  void updateEquipoActualAtIndex(int index, Function(EquiposRecord) updateFn) =>
      equipoActual[index] = updateFn(equipoActual[index]);

  List<UsersRecord> perfilesConsultados = [];
  void addToPerfilesConsultados(UsersRecord item) =>
      perfilesConsultados.add(item);
  void removeFromPerfilesConsultados(UsersRecord item) =>
      perfilesConsultados.remove(item);
  void removeAtIndexFromPerfilesConsultados(int index) =>
      perfilesConsultados.removeAt(index);
  void insertAtIndexInPerfilesConsultados(int index, UsersRecord item) =>
      perfilesConsultados.insert(index, item);
  void updatePerfilesConsultadosAtIndex(
          int index, Function(UsersRecord) updateFn) =>
      perfilesConsultados[index] = updateFn(perfilesConsultados[index]);

  String? estado = 'Consultando tu equipo…';

  ///  State fields for stateful widgets in this page.

  List<UsersRecord>? columnPreviousSnapshot;
  List<EquiposRecord>? containerPreviousSnapshot;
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
  Future cargarEquipo(BuildContext context) async {
    List<UsersRecord>? perfilesEncontrados;
    List<EquiposRecord>? equiposConsultados;

    consultaCompleta = false;
    updatePage(() {});
    tieneEquipo = false;
    updatePage(() {});
    perfilDisponible = false;
    updatePage(() {});
    tieneReferencia = false;
    updatePage(() {});
    equipoActual = [];
    updatePage(() {});
    perfilesConsultados = [];
    updatePage(() {});
    estado =
        'Consultando tu equipo… Si la consulta no termina, revisá la conexión o los permisos y reintentá.';
    updatePage(() {});
    perfilesEncontrados = await queryUsersRecordOnce(
      queryBuilder: (usersRecord) => usersRecord.where(
        'uid',
        isEqualTo: currentUserUid,
      ),
    );
    perfilesConsultados = perfilesEncontrados!.toList().cast<UsersRecord>();
    updatePage(() {});
    perfilesConsultados = perfilesConsultados
        .where((e) => e.reference == currentUserReference)
        .toList()
        .toList()
        .cast<UsersRecord>();
    updatePage(() {});
    if (perfilesConsultados.length == 0) {
      estado = 'Falta completar el perfil de tu cuenta para asociar un equipo.';
      updatePage(() {});
      consultaCompleta = true;
      updatePage(() {});
      return;
    }
    if (perfilesConsultados.firstOrNull?.equipoRef != null) {
      tieneReferencia = true;
      updatePage(() {});
    }
    if (perfilesConsultados.length > 0) {
      perfilDisponible = true;
      updatePage(() {});
      estado = 'Todavía no tenés un equipo asociado.';
      updatePage(() {});
    } else {
      estado = 'Falta completar el perfil de tu cuenta para asociar un equipo.';
      updatePage(() {});
    }

    equiposConsultados = await queryEquiposRecordOnce();
    for (int loop1Index = 0; loop1Index >= 0; loop1Index++) {
      final loop$1Items = equiposConsultados;
      if (loop$1Items == null || loop1Index >= loop$1Items.length) break;
      final currentLoop1Item = loop$1Items[loop1Index];
      if (currentLoop1Item.reference ==
          perfilesConsultados.firstOrNull?.equipoRef) {
        addToEquipoActual(currentLoop1Item);
        updatePage(() {});
        tieneEquipo = true;
        updatePage(() {});
        estado = '';
        updatePage(() {});
        break;
      }
    }
    if (perfilDisponible! && tieneReferencia! && !tieneEquipo) {
      estado =
          'El equipo asociado ya no está disponible. Podés crear uno desde esta pantalla.';
      updatePage(() {});
    }
    consultaCompleta = true;
    updatePage(() {});
  }
}
