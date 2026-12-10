// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:qr_flutter/qr_flutter.dart';

class QrReserva extends StatefulWidget {
  const QrReserva({
    super.key,
    this.width,
    this.height,
    this.data,
  });

  final double? width;
  final double? height;
  final String? data;

  @override
  State<QrReserva> createState() => _QrReservaState();
}

class _QrReservaState extends State<QrReserva> {
  @override
  Widget build(BuildContext context) {
    return QrImageView(
        data: widget.data ?? '',
        size: widget.width ?? 200,
        backgroundColor: Colors.white);
  }
}
