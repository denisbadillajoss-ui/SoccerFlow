import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/pages/nav_bar_soccer/nav_bar_soccer_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'galeria_widget.dart' show GaleriaWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class GaleriaModel extends FlutterFlowModel<GaleriaWidget> {
  ///  Local state fields for this page.

  String? busqueda = '';

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadData53t = false;
  FFUploadedFile uploadedLocalFile_uploadData53t =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData53t = '';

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
}
