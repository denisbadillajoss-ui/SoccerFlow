bool esAdmin(String? rol) {

    return (rol ?? '').toLowerCase() == 'admin';
}

String formatoMarcador(int? golesLocal, int? golesVisita) {

    return '${golesLocal ?? 0} - ${golesVisita ?? 0}';
}

String fechaCorta(DateTime? fecha) {

    if (fecha == null) {
      return '';
    }
    return DateFormat('dd/MM/yyyy').format(fecha);
}

String codigoQrReserva(String? reservaId) {

    return 'SOCCERFLOW-RESERVA-${reservaId ?? ''}';
}

String etiquetaEstado(String? estado) {

    final e = (estado ?? '').trim();
    if (e.isEmpty) return 'Sin estado';
    return e[0].toUpperCase() + e.substring(1).toLowerCase();
}
