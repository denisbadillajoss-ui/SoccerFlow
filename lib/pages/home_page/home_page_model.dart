import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/nav_bar_soccer/nav_bar_soccer_widget.dart';
import 'dart:ui';
import '/backend/schema/structs/index.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  String? estadoClima = 'Consultando el clima…';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in HomePage widget.
  UsersRecord? perfilInicial;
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
  Future abrirMiEquipo(
    BuildContext context, {
    bool? paraPartidos,
  }) async {
    UsersRecord? perfilEquipo;
    List<EquiposRecord>? equiposPropios;

    perfilEquipo = await queryUsersRecordOnce(
      queryBuilder: (usersRecord) => usersRecord.where(
        'uid',
        isEqualTo: currentUserUid,
      ),
      singleRecord: true,
    ).then((s) => s.firstOrNull);
    if (perfilEquipo != null) {
      if (perfilEquipo?.equipoRef != null) {
        context.pushNamed(
          DetallesEquiposWidget.routeName,
          queryParameters: {
            'equipoRef': serializeParam(
              perfilEquipo?.equipoRef,
              ParamType.DocumentReference,
            ),
          }.withoutNulls,
        );
      } else {
        equiposPropios = await queryEquiposRecordOnce(
          queryBuilder: (equiposRecord) => equiposRecord.where(
            'ownerId',
            isEqualTo: currentUserUid,
          ),
        );
        if (equiposPropios?.length == 1) {
          await perfilEquipo!.reference.update(createUsersRecordData(
            equipoRef: equiposPropios?.firstOrNull?.reference,
          ));

          context.pushNamed(
            DetallesEquiposWidget.routeName,
            queryParameters: {
              'equipoRef': serializeParam(
                equiposPropios?.firstOrNull?.reference,
                ParamType.DocumentReference,
              ),
            }.withoutNulls,
          );
        } else if (((equiposPropios!).toList().length > 1)!) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Hay varios equipos asociados a tu usuario. Falta definir cuál es tu equipo activo.',
                style: TextStyle(),
              ),
              duration: Duration(milliseconds: 4000),
            ),
          );
        } else if (paraPartidos!) {
          var confirmDialogResponse = await showDialog<bool>(
                context: context,
                builder: (alertDialogContext) {
                  return AlertDialog(
                    title: Text('Todavía no tenés equipo'),
                    content:
                        Text('Creá tu equipo para consultar sus partidos.'),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(alertDialogContext, false),
                        child: Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(alertDialogContext, true),
                        child: Text('Crear equipo'),
                      ),
                    ],
                  );
                },
              ) ??
              false;
          if (confirmDialogResponse) {
            context.pushNamed(CrearequipoWidget.routeName);
          }
        } else {
          context.pushNamed(CrearequipoWidget.routeName);
        }
      }
    } else {
      context.pushNamed(RegistroWidget.routeName);
    }
  }

  Future cargarClima(BuildContext context) async {
    ApiCallResponse? respuestaClima;

    estadoClima = 'Consultando el clima…';
    updatePage(() {});
    respuestaClima = await ClimaNaranjoCall.call();

    if ((respuestaClima?.succeeded ?? true)) {
      if ((ClimaNaranjoStruct.maybeFromMap((respuestaClima?.jsonBody ?? ''))
                      ?.currentWeather
                      ?.time !=
                  null &&
              ClimaNaranjoStruct.maybeFromMap((respuestaClima?.jsonBody ?? ''))
                      ?.currentWeather
                      ?.time !=
                  '') &&
          (ClimaNaranjoStruct.maybeFromMap((respuestaClima?.jsonBody ?? ''))
                  ?.currentWeather
                  ?.temperature !=
              null)) {
        estadoClima =
            'Clima en Naranjo: ${ClimaNaranjoStruct.maybeFromMap((respuestaClima?.jsonBody ?? ''))?.currentWeather?.temperature?.toString()} °C';
        updatePage(() {});
      } else {
        estadoClima = 'Clima no disponible. Tocá para reintentar.';
        updatePage(() {});
      }
    } else {
      estadoClima = 'Clima no disponible. Tocá para reintentar.';
      updatePage(() {});
    }
  }
}
