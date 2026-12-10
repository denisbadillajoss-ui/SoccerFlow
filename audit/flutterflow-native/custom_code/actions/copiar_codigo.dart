import 'package:flutter/services.dart';

Future copiarCodigo(String? codigo) async {
  await Clipboard.setData(ClipboardData(text: codigo ?? ''));
}