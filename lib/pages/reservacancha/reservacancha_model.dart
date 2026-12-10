import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'reservacancha_widget.dart' show ReservacanchaWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReservacanchaModel extends FlutterFlowModel<ReservacanchaWidget> {
  ///  Local state fields for this page.

  DateTime? fechaSeleccionada;

  List<String> fechasElegidas = [];
  void addToFechasElegidas(String item) => fechasElegidas.add(item);
  void removeFromFechasElegidas(String item) => fechasElegidas.remove(item);
  void removeAtIndexFromFechasElegidas(int index) =>
      fechasElegidas.removeAt(index);
  void insertAtIndexInFechasElegidas(int index, String item) =>
      fechasElegidas.insert(index, item);
  void updateFechasElegidasAtIndex(int index, Function(String) updateFn) =>
      fechasElegidas[index] = updateFn(fechasElegidas[index]);

  String? nombreCancha = '';

  String? ubicacionCancha = '';

  String? descripcionCancha = '';

  double? precioCancha = 0.0;

  bool? disponible = false;

  String? estado = 'Consultando la cancha…';

  ///  State fields for stateful widgets in this page.

  DateTime? datePicked;
  // State field(s) for DiaReserva widget.
  String? diaReservaValue;
  FormFieldController<String>? diaReservaValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future cargarCancha(BuildContext context) async {
    CanchasRecord? canchaRecibida;

    disponible = false;
    updatePage(() {});
    if (widget!.canchaRef != null) {
      estado =
          'Consultando la cancha… Si no termina, revisá la conexión o los permisos y reintentá. También podés volver a Canchas.';
      updatePage(() {});
      canchaRecibida = await CanchasRecord.getDocumentOnce(widget!.canchaRef!);
      if ((canchaRecibida != null) && canchaRecibida!.activa) {
        nombreCancha = canchaRecibida?.nombre;
        updatePage(() {});
        ubicacionCancha = canchaRecibida?.ubicacion;
        updatePage(() {});
        descripcionCancha = canchaRecibida?.descripcion;
        updatePage(() {});
        precioCancha = canchaRecibida?.precio;
        updatePage(() {});
        disponible = true;
        updatePage(() {});
        estado = '';
        updatePage(() {});
      } else {
        estado =
            'Esta cancha ya no está disponible. Volvé a Canchas para elegir otra.';
        updatePage(() {});
      }
    } else {
      estado = 'No se recibió una cancha. Volvé a Canchas para elegir una.';
      updatePage(() {});
    }
  }
}
