import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'nav_bar_soccer_model.dart';
export 'nav_bar_soccer_model.dart';

class NavBarSoccerWidget extends StatefulWidget {
  const NavBarSoccerWidget({super.key});

  @override
  State<NavBarSoccerWidget> createState() => _NavBarSoccerWidgetState();
}

class _NavBarSoccerWidgetState extends State<NavBarSoccerWidget> {
  late NavBarSoccerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavBarSoccerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 64.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).tertiary,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.spaceBetween).flutterValue,
          children: [
            MergeSemantics(
                child: Semantics(
              label: 'Inicio',
              child: FlutterFlowIconButton(
                borderRadius: 16.0,
                buttonSize: 48.0,
                fillColor: (getCurrentRoute(context) == '/') ||
                        (getCurrentRoute(context) == '/homePage')
                    ? FlutterFlowTheme.of(context).secondary
                    : FlutterFlowTheme.of(context).tertiary,
                icon: Icon(
                  Icons.home,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 30.0,
                ),
                onPressed: () async {
                  if ((getCurrentRoute(context) != '/') &&
                      (getCurrentRoute(context) != '/homePage')) {
                    context.goNamed(HomePageWidget.routeName);
                  }
                },
              ),
            )),
            MergeSemantics(
                child: Semantics(
              label: 'Mi Equipo',
              child: FlutterFlowIconButton(
                borderRadius: 16.0,
                buttonSize: 48.0,
                fillColor: getCurrentRoute(context) == '/miEquipo'
                    ? FlutterFlowTheme.of(context).secondary
                    : FlutterFlowTheme.of(context).tertiary,
                icon: Icon(
                  Icons.account_circle,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 30.0,
                ),
                onPressed: () async {
                  await _model.abrirMiEquipo(context);
                },
              ),
            )),
            MergeSemantics(
                child: Semantics(
              label: 'Equipos',
              child: FlutterFlowIconButton(
                borderRadius: 16.0,
                buttonSize: 48.0,
                fillColor: getCurrentRoute(context) == '/equipos'
                    ? FlutterFlowTheme.of(context).secondary
                    : FlutterFlowTheme.of(context).tertiary,
                icon: Icon(
                  Icons.sports_soccer,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 30.0,
                ),
                onPressed: () async {
                  if (getCurrentRoute(context) != '/equipos') {
                    context.goNamed(EquiposWidget.routeName);
                  }
                },
              ),
            )),
          ],
        ),
      ),
    );
  }
}
