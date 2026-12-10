import '/auth/base_auth_user_provider.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'nav_bar_soccer_widget.dart' show NavBarSoccerWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NavBarSoccerModel extends FlutterFlowModel<NavBarSoccerWidget> {
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future abrirMiEquipo(BuildContext context) async {
    if (!loggedIn) {
      context.goNamed(LoginWidget.routeName);
    } else if (getCurrentRoute(context) != '/miEquipo') {
      context.goNamed(MiEquipoWidget.routeName);
    }
  }
}
