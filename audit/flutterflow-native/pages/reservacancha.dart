@Page(route: '/reservacancha', onlyAuthenticated: true)
class reservacancha {
  final DocumentReference<canchas>? canchaRef;
  DateTime fechaSeleccionada;
  List<String> fechasElegidas;
  String nombreCancha = '';
  String ubicacionCancha = '';
  String descripcionCancha = '';
  double precioCancha = 0;
  bool disponible = false;
  String estado = 'Consultando la cancha…';
  onLoad() {
    appState.ultimoCodigoReserva = '';
    cargarCancha();
  }

  cargarCancha() {
    disponible = false;
    if (canchaRef.isSet) {
      estado =
          'Consultando la cancha… Si no termina, revisá la conexión o los permisos y reintentá. También podés volver a Canchas.';
      FirestoreRead(canchas, canchaRef, outputAs: 'canchaRecibida');
      if (canchaRecibida.isSet && canchaRecibida.activa) {
        nombreCancha = canchaRecibida.nombre;
        ubicacionCancha = canchaRecibida.ubicacion;
        descripcionCancha = canchaRecibida.descripcion;
        precioCancha = canchaRecibida.precio;
        disponible = true;
        estado = '';
      } else {
        estado =
            'Esta cancha ya no está disponible. Volvé a Canchas para elegir otra.';
      }
    } else {
      estado = 'No se recibió una cancha. Volvé a Canchas para elegir una.';
    }
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Reserva de cancha',
        style: appBarTitle,
        color: primary,
        key: '0g39',
      ),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver sin reservar',
        onTap: () {
          context.push(Canchas(), replaceRoute: true);
        },
        key: 'ukdh',
      ),
      actions: [
        IconButton(
          'refresh',
          size: 24,
          color: primary,
          buttonSize: 48,
          showLoadingIndicator: true,
          semanticLabel: 'Reintentar consulta',
          onTap: () {
            cargarCancha();
          },
          key: '90xb',
        ),
      ],
      defaultBackButton: false,
      backgroundColor: secondary,
      centerTitle: false,
      key: '5rtn',
    ),
    body: Column(
      children: [
        Text(
          estado,
          style: bodyMedium,
          color: secondaryText,
          visible: estado.isSet ?? false,
          key: 'ojf9',
        ),
        Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    Text(
                      nombreCancha,
                      style: titleLarge,
                      color: info,
                      name: 'NOMBREDELACANCHA',
                      key: 'glx8',
                    ),
                  ),
                  IconButton(
                    'calendar_month',
                    size: 24,
                    color: info,
                    buttonSize: 48,
                    semanticLabel: 'Elegir fecha',
                    onTap: () {
                      DatePicker(
                        allowPast: false,
                        defaultDateTime: globalProperties.currentTimestamp,
                        outputAs: 'fechaElegida',
                      );
                      if (fechaElegida.isSet) {
                        fechaSeleccionada = fechaElegida;
                        fechasElegidas.clear();
                        fechasElegidas.add(
                          DateFormat(fechaElegida, 'dd/MM/yyyy'),
                        );
                        SetFormField(
                          'DiaReserva',
                          DateFormat(fechaElegida, 'dd/MM/yyyy'),
                        );
                      }
                    },
                    key: 'db6x',
                  ),
                ],
                spacing: 12,
                key: 'h2ti',
              ),
              Text(
                ubicacionCancha,
                style: bodyMedium,
                color: info,
                key: '55yi',
              ),
              Text(
                descripcionCancha,
                style: bodyMedium,
                color: info,
                key: 'h3kl',
              ),
              Text(
                'Precio informado: $precioCancha',
                style: bodyMedium,
                color: info,
                key: '2eo2',
              ),
              Dropdown(
                options: fechasElegidas,
                hint: 'Elegí la fecha con el calendario',
                label: 'Fecha',
                width: double.infinity,
                height: 56,
                fillColor: tertiary,
                borderColor: secondary,
                borderRadius: 12,
                textStyle: TextStyle(style: bodyMedium, color: primary),
                labelStyle: TextStyle(style: labelMedium),
                name: 'DiaReserva',
                key: 'vpk0',
              ),
            ],
            crossAxis: CrossAxis.stretch,
            spacing: 16,
            minSize: MainAxisSize.min,
            key: 'e64i',
          ),
          color: primary,
          borderRadius: 24,
          width: double.infinity,
          visible: disponible ?? false,
          key: 'pdxu',
        ),
        Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                'No se puede confirmar una reserva',
                style: titleMedium,
                color: primary,
                key: 'hucl',
              ),
              Text(
                'Esta cancha no tiene horarios de reserva habilitados. No se realizó ninguna reserva ni cobro. Volvé a Canchas para continuar.',
                style: bodyMedium,
                color: secondaryText,
                key: '04os',
              ),
            ],
            crossAxis: CrossAxis.stretch,
            spacing: 12,
            minSize: MainAxisSize.min,
            key: 'lf09',
          ),
          color: secondaryBackground,
          borderRadius: 24,
          width: double.infinity,
          visible: disponible ?? false,
          key: 'xgux',
        ),
        Button(
          'Volver a Canchas',
          width: double.infinity,
          height: 52,
          textColor: info,
          borderRadius: 24,
          translationKey: 'gz1lqxi5',
          onTap: () {
            context.push(Canchas(), replaceRoute: true);
          },
          key: '3up3',
        ),
        QrReserva(
          data: appState.ultimoCodigoReserva,
          visible: appState.ultimoCodigoReserva.isSet ?? false,
          width: 160,
          height: 160,
          key: 'rdew',
        ),
        Button(
          'Copiar código',
          visible: appState.ultimoCodigoReserva.isSet ?? false,
          height: 40,
          style: titleSmall,
          elevation: 0,
          innerPadding: EdgeInsets.only(left: 16, right: 16),
          translationKey: 'j8l0zmdr',
          onTap: () {
            actions.copiarCodigo(codigo: appState.ultimoCodigoReserva);
            snackBar(
              'Código copiado',
              backgroundColor: secondary,
              color: primaryText,
            );
          },
          key: 'dkqq',
        ),
      ],
      crossAxis: CrossAxis.stretch,
      spacing: 20,
      scrollable: true,
      minSize: MainAxisSize.min,
      padding: EdgeInsets.all(16),
      key: 'chx8',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'i9ep',
  );
}
