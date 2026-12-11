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