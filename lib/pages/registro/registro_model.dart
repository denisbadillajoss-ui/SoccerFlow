import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'registro_widget.dart' show RegistroWidget;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistroModel extends FlutterFlowModel<RegistroWidget> {
  ///  Local state fields for this page.

  bool? elegirCuenta = false;

  bool? completarPerfil = false;

  bool? recuperarPerfil = false;

  String? uidObjetivo = '';

  String? correoObjetivo = '';

  String? mensaje = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? perfilSesion;
  // State field(s) for Nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  String? _nombreTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9fy4n48r' /* Completá este campo */,
      );
    }

    if (!RegExp('.*\\S.*').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'l2jfozcg' /* Ingresá tu nombre */,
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
        'niri9udn' /* Completá este campo */,
      );
    }

    if (!RegExp('^[0-9]+\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '3rtk6j5x' /* Ingresá tu teléfono */,
      );
    }
    return null;
  }

  // State field(s) for Correo widget.
  FocusNode? correoFocusNode;
  TextEditingController? correoTextController;
  String? Function(BuildContext, String?)? correoTextControllerValidator;
  String? _correoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'zo3l55ty' /* Completá este campo */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'rnp17f0r' /* Ingresá un correo válido */,
      );
    }
    return null;
  }

  // State field(s) for Contrasena widget.
  late FocusNode contrasenaPasswordVisibilityFocusNode;
  FocusNode? contrasenaFocusNode;
  TextEditingController? contrasenaTextController;
  late bool contrasenaVisibility;
  String? Function(BuildContext, String?)? contrasenaTextControllerValidator;
  String? _contrasenaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        't66yguoj' /* Usá al menos 6 caracteres */,
      );
    }

    return null;
  }

  // Stores action output result for [Auth - Create Account] action in Button widget.
  String? errorRegistro;
  // Stores action output result for [Auth - Log In] action in Button widget.
  String? errorRecuperacion;

  @override
  void initState(BuildContext context) {
    nombreTextControllerValidator = _nombreTextControllerValidator;
    numeroTextControllerValidator = _numeroTextControllerValidator;
    correoTextControllerValidator = _correoTextControllerValidator;
    contrasenaPasswordVisibilityFocusNode = FocusNode();
    contrasenaVisibility = false;
    contrasenaTextControllerValidator = _contrasenaTextControllerValidator;
  }

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    numeroFocusNode?.dispose();
    numeroTextController?.dispose();

    correoFocusNode?.dispose();
    correoTextController?.dispose();

    contrasenaFocusNode?.dispose();
    contrasenaTextController?.dispose();
    contrasenaPasswordVisibilityFocusNode.dispose();
  }

  /// Action blocks.
  Future volver(BuildContext context) async {
    if (loggedIn) {
      var confirmDialogResponse = await showDialog<bool>(
            context: context,
            builder: (alertDialogContext) {
              return AlertDialog(
                title: Text('Volver al acceso'),
                content: Text(
                    'Para volver a Login se cerrará la sesión actual. Tu cuenta y tus datos se conservarán.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext, false),
                    child: Text('Seguir aquí'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext, true),
                    child: Text('Cerrar sesión'),
                  ),
                ],
              );
            },
          ) ??
          false;
      if (confirmDialogResponse) {
        uidObjetivo = '';
        updatePage(() {});
        correoObjetivo = '';
        updatePage(() {});
        completarPerfil = false;
        updatePage(() {});
        elegirCuenta = false;
        updatePage(() {});
        mensaje = '';
        updatePage(() {});
        FFAppState().ultimoCodigoReserva = '';
        FFAppState().update(() {});
        recuperarPerfil = false;
        updatePage(() {});
        GoRouter.of(context).prepareAuthEvent();
        await authManager.signOut();
        GoRouter.of(context).clearRedirectLocation();

        context.goNamedAuth(LoginWidget.routeName, context.mounted);
      }
    } else {
      context.goNamedAuth(LoginWidget.routeName, context.mounted);
    }
  }

  Future guardarDatosPerfil(
    BuildContext context, {
    String? nombre,
    String? telefono,
  }) async {
    UsersRecord? perfilObjetivo;

    if (loggedIn && (currentUserUid == uidObjetivo)) {
      mensaje =
          'Esperando confirmación del perfil. Si no termina, revisá la conexión o los permisos y reintentá. La cuenta ya existe.';
      updatePage(() {});
      perfilObjetivo = await queryUsersRecordOnce(
        queryBuilder: (usersRecord) => usersRecord.where(
          'uid',
          isEqualTo: uidObjetivo,
        ),
        singleRecord: true,
      ).then((s) => s.firstOrNull);
      if (perfilObjetivo != null) {
        if (perfilObjetivo?.reference == currentUserReference) {
          await currentUserReference!.update(createUsersRecordData(
            displayName: perfilObjetivo?.displayName != null &&
                    perfilObjetivo?.displayName != ''
                ? perfilObjetivo?.displayName
                : nombre,
            phoneNumber: perfilObjetivo?.phoneNumber != null &&
                    perfilObjetivo?.phoneNumber != ''
                ? perfilObjetivo?.phoneNumber
                : telefono,
          ));
          await comprobarPerfil(context);
        } else {
          mensaje =
              'El perfil encontrado no corresponde al documento de esta cuenta. No se modificaron datos. Pedí a la administración que revise la asociación del perfil.';
          updatePage(() {});
        }
      } else {
        recuperarPerfil = true;
        updatePage(() {});
        mensaje =
            'No se encontró el perfil de esta cuenta. Ingresá su contraseña y reintentá para recuperar el perfil con el mismo usuario. Si el acceso sigue fallando, la administración debe revisar los permisos de perfiles.';
        updatePage(() {});
      }
    } else {
      mensaje = 'La sesión cambió. Elegí con qué cuenta querés continuar.';
      updatePage(() {});
      elegirCuenta = loggedIn;
      updatePage(() {});
      completarPerfil = false;
      updatePage(() {});
      uidObjetivo = '';
      updatePage(() {});
      correoObjetivo = '';
      updatePage(() {});
    }
  }

  Future comprobarPerfil(BuildContext context) async {
    UsersRecord? perfilConfirmado;

    perfilConfirmado = await UsersRecord.getDocumentOnce(currentUserReference!);
    if ((perfilConfirmado?.uid == uidObjetivo) &&
        (perfilConfirmado?.displayName != null &&
            perfilConfirmado?.displayName != '') &&
        (perfilConfirmado?.phoneNumber != null &&
            perfilConfirmado?.phoneNumber != '')) {
      mensaje = '';
      updatePage(() {});

      context.goNamed(HomePageWidget.routeName);
    } else {
      mensaje =
          'El perfil no quedó completo. Revisá los datos y reintentá guardar; no se creará otra cuenta.';
      updatePage(() {});
    }
  }
}
