import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/nav_bar_soccer/nav_bar_soccer_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'dart:async';
import 'equipos_widget.dart' show EquiposWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EquiposModel extends FlutterFlowModel<EquiposWidget> {
  ///  Local state fields for this page.

  String? busqueda = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for BuscarEquipo widget.
  FocusNode? buscarEquipoFocusNode;
  TextEditingController? buscarEquipoTextController;
  String? Function(BuildContext, String?)? buscarEquipoTextControllerValidator;
  Completer<List<EquiposRecord>>? firestoreRequestCompleter;
  // Model for NavBarSoccer component.
  late NavBarSoccerModel navBarSoccerModel;

  @override
  void initState(BuildContext context) {
    navBarSoccerModel = createModel(context, () => NavBarSoccerModel());
  }

  @override
  void dispose() {
    buscarEquipoFocusNode?.dispose();
    buscarEquipoTextController?.dispose();

    navBarSoccerModel.dispose();
  }

  /// Additional helper methods.
  Future waitForFirestoreRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
