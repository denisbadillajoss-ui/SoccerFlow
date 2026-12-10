import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'crearequipo_widget.dart' show CrearequipoWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CrearequipoModel extends FlutterFlowModel<CrearequipoWidget> {
  ///  Local state fields for this page.

  DocumentReference? equipoDestino;

  bool? listo = false;

  bool? cambiosSinGuardar = false;

  bool? autorizado = false;

  bool? asociacionValida = false;

  List<EquiposRecord> equiposPropios = [];
  void addToEquiposPropios(EquiposRecord item) => equiposPropios.add(item);
  void removeFromEquiposPropios(EquiposRecord item) =>
      equiposPropios.remove(item);
  void removeAtIndexFromEquiposPropios(int index) =>
      equiposPropios.removeAt(index);
  void insertAtIndexInEquiposPropios(int index, EquiposRecord item) =>
      equiposPropios.insert(index, item);
  void updateEquiposPropiosAtIndex(
          int index, Function(EquiposRecord) updateFn) =>
      equiposPropios[index] = updateFn(equiposPropios[index]);

  List<EquiposRecord> equiposPrecargados = [];
  void addToEquiposPrecargados(EquiposRecord item) =>
      equiposPrecargados.add(item);
  void removeFromEquiposPrecargados(EquiposRecord item) =>
      equiposPrecargados.remove(item);
  void removeAtIndexFromEquiposPrecargados(int index) =>
      equiposPrecargados.removeAt(index);
  void insertAtIndexInEquiposPrecargados(int index, EquiposRecord item) =>
      equiposPrecargados.insert(index, item);
  void updateEquiposPrecargadosAtIndex(
          int index, Function(EquiposRecord) updateFn) =>
      equiposPrecargados[index] = updateFn(equiposPrecargados[index]);

  String? estadoOperacion = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Nombreequipo widget.
  FocusNode? nombreequipoFocusNode;
  TextEditingController? nombreequipoTextController;
  String? Function(BuildContext, String?)? nombreequipoTextControllerValidator;
  String? _nombreequipoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'o0xpp1od' /* Completá este campo */,
      );
    }

    if (!RegExp('.*\\S.*').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'kcobn5v5' /* Ingresá un dato válido */,
      );
    }
    return null;
  }

  // State field(s) for Ciudadsede widget.
  FocusNode? ciudadsedeFocusNode;
  TextEditingController? ciudadsedeTextController;
  String? Function(BuildContext, String?)? ciudadsedeTextControllerValidator;
  String? _ciudadsedeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hhgefe90' /* Completá este campo */,
      );
    }

    if (!RegExp('.*\\S.*').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'xujqjczc' /* Ingresá un dato válido */,
      );
    }
    return null;
  }

  // State field(s) for Capitan widget.
  FocusNode? capitanFocusNode;
  TextEditingController? capitanTextController;
  String? Function(BuildContext, String?)? capitanTextControllerValidator;
  String? _capitanTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'm1vqz2yv' /* Completá este campo */,
      );
    }

    if (!RegExp('.*\\S.*').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'p0gquu0v' /* Ingresá un dato válido */,
      );
    }
    return null;
  }

  // State field(s) for PORTERO widget.
  FocusNode? porteroFocusNode;
  TextEditingController? porteroTextController;
  String? Function(BuildContext, String?)? porteroTextControllerValidator;
  String? _porteroTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ht3q2okn' /* Completá este campo */,
      );
    }

    if (!RegExp('.*\\S.*').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '4ohlvlqj' /* Ingresá un dato válido */,
      );
    }
    return null;
  }

  // State field(s) for Numero widget.
  FocusNode? numeroFocusNode;
  TextEditingController? numeroTextController;
  String? Function(BuildContext, String?)? numeroTextControllerValidator;
  String? _numeroTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'gtrqk6nm' /* Completá este campo */,
      );
    }

    if (!RegExp('^[1-9][0-9]*\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '1cusu7g4' /* Ingresá un entero mayor que ce... */,
      );
    }
    return null;
  }

  // Stores action output result for [Backend Call - Read Document] action in CREAR widget.
  UsersRecord? perfilGuardar;
  // Stores action output result for [Firestore Query - Query a collection] action in CREAR widget.
  List<EquiposRecord>? equiposVerificados;
  // Stores action output result for [Backend Call - Create Document] action in CREAR widget.
  EquiposRecord? equipoCreado;

  @override
  void initState(BuildContext context) {
    nombreequipoTextControllerValidator = _nombreequipoTextControllerValidator;
    ciudadsedeTextControllerValidator = _ciudadsedeTextControllerValidator;
    capitanTextControllerValidator = _capitanTextControllerValidator;
    porteroTextControllerValidator = _porteroTextControllerValidator;
    numeroTextControllerValidator = _numeroTextControllerValidator;
  }

  @override
  void dispose() {
    nombreequipoFocusNode?.dispose();
    nombreequipoTextController?.dispose();

    ciudadsedeFocusNode?.dispose();
    ciudadsedeTextController?.dispose();

    capitanFocusNode?.dispose();
    capitanTextController?.dispose();

    porteroFocusNode?.dispose();
    porteroTextController?.dispose();

    numeroFocusNode?.dispose();
    numeroTextController?.dispose();
  }

  /// Action blocks.
  Future cargarEdicion(BuildContext context) async {
    List<EquiposRecord>? equiposEditables;

    listo = false;
    updatePage(() {});
    estadoOperacion =
        'Consultando el equipo. Si no se completa, revisá tu conexión o permisos y reintentá.';
    updatePage(() {});
    equiposEditables = await queryEquiposRecordOnce(
      queryBuilder: (equiposRecord) => equiposRecord.where(
        'ownerId',
        isEqualTo: currentUserUid,
      ),
    );
    equiposPrecargados = [];
    updatePage(() {});
    for (int loop1Index = 0; loop1Index >= 0; loop1Index++) {
      final loop$1Items = equiposEditables;
      if (loop$1Items == null || loop1Index >= loop$1Items.length) break;
      final currentLoop1Item = loop$1Items[loop1Index];
      if (currentLoop1Item.reference == widget!.equipoRef) {
        addToEquiposPrecargados(currentLoop1Item);
        updatePage(() {});
        listo = true;
        updatePage(() {});
        break;
      }
    }
    if (widget!.equipoRef == null) {
      listo = true;
      updatePage(() {});
      estadoOperacion = '';
      updatePage(() {});
    } else if (listo!) {
      equipoDestino = equiposPrecargados.firstOrNull?.reference;
      updatePage(() {});
      estadoOperacion = '';
      updatePage(() {});
    } else {
      estadoOperacion =
          'El equipo fue eliminado o no tenés permiso para editarlo. Volvé a Mi Equipo.';
      updatePage(() {});
    }

    cambiosSinGuardar = false;
    updatePage(() {});
  }

  Future salir(BuildContext context) async {
    if (cambiosSinGuardar!) {
      var confirmDialogResponse = await showDialog<bool>(
            context: context,
            builder: (alertDialogContext) {
              return AlertDialog(
                title: Text('Descartar cambios'),
                content: Text(
                    'Tenés cambios sin guardar. ¿Querés volver a Mi Equipo?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext, false),
                    child: Text('Seguir editando'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext, true),
                    child: Text('Descartar'),
                  ),
                ],
              );
            },
          ) ??
          false;
      if (confirmDialogResponse) {
        context.goNamed(MiEquipoWidget.routeName);
      }
    } else {
      context.goNamed(MiEquipoWidget.routeName);
    }
  }

  Future asociarEquipo(BuildContext context) async {
    UsersRecord? perfilAsociado;

    estadoOperacion =
        'El equipo está guardado. Completando su asociación; si falla, reintentá con el mismo botón.';
    updatePage(() {});

    await currentUserReference!.update(createUsersRecordData(
      equipoRef: equipoDestino,
    ));
    perfilAsociado = await UsersRecord.getDocumentOnce(currentUserReference!);
    if (perfilAsociado?.equipoRef == equipoDestino) {
      cambiosSinGuardar = false;
      updatePage(() {});

      context.goNamed(MiEquipoWidget.routeName);
    } else {
      estadoOperacion =
          'El equipo está guardado, pero no se confirmó la asociación. Revisá tus permisos y reintentá; no se creará otro equipo.';
      updatePage(() {});
    }
  }
}
