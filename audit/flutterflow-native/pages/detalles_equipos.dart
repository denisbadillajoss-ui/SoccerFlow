@Page(route: '/detallesEquipos', onlyAuthenticated: true)
class DetallesEquipos {
  final DocumentReference<equipos>? equipoRef;
  List<equipos> datosEquipo;
  bool encontrado = false;
  String estado = 'Consultando el equipo…';
  onLoad() {
    consultarEquipo();
  }

  consultarEquipo() {
    encontrado = false;
    estado =
        'Consultando el equipo… Si no se completa, revisá la conexión o los permisos y reintentá.';
    FirestoreQuery(
      equipos,
      singleTimeQuery: true,
      outputAs: 'equiposConsultados',
    );
    datosEquipo.clear();
    for (final item in equiposConsultados) {
      if ((DocumentReferenceOf(item)) == equipoRef) {
        datosEquipo.add(item);
        encontrado = true;
        estado = '';
        break;
      }
    }
    if (!equipoRef.isSet) {
      estado =
          'No se recibió un equipo. Volvé a Equipos para elegir uno.';
    } else if (!encontrado) {
      estado =
          'El equipo ya no está disponible. Volvé a Equipos para elegir otro.';
    }
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Detalles del equipo',
        style: appBarTitle,
        color: primary,
        key: 'hbzx',
      ),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver',
        onTap: () {
          context.safePop();
        },
        key: 'x208',
      ),
      actions: [
        IconButton(
          'refresh',
          size: 24,
          color: primary,
          buttonSize: 48,
          showLoadingIndicator: true,
          semanticLabel: 'Reintentar consulta del equipo',
          onTap: () {
            consultarEquipo();
          },
          key: 'merb',
        ),
      ],
      defaultBackButton: false,
      backgroundColor: secondary,
      key: 'y2pa',
    ),
    body: Column(
      children: [
        Expanded(
          Column(
            children: [
              Text(
                estado,
                style: bodyMedium,
                color: secondaryText,
                visible: estado.isSet ?? false,
                key: 'o7w1',
              ),
              Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          'sports_soccer_outlined',
                          color: info,
                          key: '7hyr',
                        ),
                        Expanded(
                          Text(
                            datosEquipo.first.nombre,
                            style: titleLarge,
                            color: info,
                            key: 'qtkm',
                          ),
                        ),
                      ],
                      spacing: 12,
                      key: 'okce',
                    ),
                    Text(
                      datosEquipo.first.ciudad,
                      style: bodyMedium,
                      color: info,
                      key: 'u83f',
                    ),
                    Text(
                      'Capitán: ${datosEquipo.first.capitan}',
                      style: bodyMedium,
                      color: info,
                      key: 's784',
                    ),
                    Text(
                      'Portero: ${datosEquipo.first.portero}',
                      style: bodyMedium,
                      color: info,
                      key: '4n2d',
                    ),
                    Text(
                      'Integrantes: ${datosEquipo.first.cantidadMiembros}',
                      style: bodyMedium,
                      color: info,
                      key: 'r3gx',
                    ),
                  ],
                  crossAxis: CrossAxis.stretch,
                  spacing: 16,
                  minSize: MainAxisSize.min,
                  key: '17r1',
                ),
                color: primary,
                borderRadius: 24,
                width: double.infinity,
                visible: encontrado ?? false,
                key: 'yz18',
              ),
              Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Partidos',
                      style: titleMedium,
                      color: primary,
                      key: 'hhg8',
                    ),
                    Text(
                      'Consultar la agenda del equipo',
                      onTap: () { context.push(Partidos(equipoRef: equipoRef)); },
                      style: bodyLarge,
                      color: primary,
                      key: '23aq',
                    ),
                    Text(
                      'Tocá la agenda para ver los partidos de este equipo.',
                      style: bodyMedium,
                      color: secondaryText,
                      key: 'uqlu',
                    ),
                  ],
                  crossAxis: CrossAxis.start,
                  spacing: 12,
                  minSize: MainAxisSize.min,
                  key: 'wman',
                ),
                color: secondaryBackground,
                borderRadius: 20,
                visible: encontrado ?? false,
                key: 'i1y1',
              ),
              Button(
                'Solicitar unirse',
                width: double.infinity,
                height: 52,
                color: secondary,
                textColor: primary,
                borderRadius: 24,
                style: titleSmall,
                translationKey: 'fky1alwz',
                visible: encontrado ?? false,
                onTap: () {
                  ConfirmDialog(
                    title: 'Incorporaciones no habilitadas',
                    message:
                        'No hay un proceso de solicitud y aprobación disponible para este equipo. No se modificó tu equipo actual.',
                    confirmText: 'Volver a Equipos',
                    dismissText: 'Seguir aquí',
                    onConfirm: () {
                      context.push(Equipos(), allowBack: false);
                    },
                  );
                },
                key: 'uygv',
              ),
              Button(
                'Volver a Equipos',
                variant: ButtonVariant.outlined,
                width: double.infinity,
                height: 48,
                translationKey: '7824n057',
                visible: !(encontrado ?? false),
                onTap: () {
                  context.push(Equipos(), allowBack: false);
                },
                key: '4eql',
              ),
            ],
            crossAxis: CrossAxis.stretch,
            spacing: 20,
            scrollable: true,
            padding: EdgeInsets.all(24),
            key: 'veg4',
          ),
        ),
        NavBarSoccer(key: '6273'),
      ],
      crossAxis: CrossAxis.stretch,
      key: 'yimk',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'qrbj',
  );
}
