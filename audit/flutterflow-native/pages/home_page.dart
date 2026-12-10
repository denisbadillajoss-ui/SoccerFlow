@Page(route: '/', onlyAuthenticated: true)
class HomePage {
  String estadoClima = 'Consultando el clima…';
  onLoad() {
    cargarClima();
    FirestoreQuery(
      users,
      where: [FirestoreWhere('uid', '==', currentUser.uid)],
      singleTimeQuery: true,
      singleDocument: true,
      outputAs: 'perfilInicial',
    );
    if (!perfilInicial.isSet ||
        perfilInicial.display_name == '' ||
        perfilInicial.phone_number == '') {
      snackBar('Completá tu nombre y teléfono para terminar el registro.');
      context.push(Registro(), allowBack: false);
    }
  }

  abrirMiEquipo({bool paraPartidos}) {
    FirestoreQuery(
      users,
      where: [FirestoreWhere('uid', '==', currentUser.uid)],
      singleTimeQuery: true,
      singleDocument: true,
      outputAs: 'perfilEquipo',
    );
    if (perfilEquipo.isSet) {
      if (perfilEquipo.equipoRef.isSet) {
        context.push(DetallesEquipos(equipoRef: perfilEquipo.equipoRef));
      } else {
        FirestoreQuery(
          equipos,
          where: [FirestoreWhere('ownerId', '==', currentUser.uid)],
          singleTimeQuery: true,
          outputAs: 'equiposPropios',
        );
        if ((Count(equiposPropios)) == 1) {
          FirestoreUpdate(
            DocumentReferenceOf(perfilEquipo),
            collection: users,
            fields: {'equipoRef': DocumentReferenceOf(equiposPropios.first)},
          );
          context.push(
            DetallesEquipos(
              equipoRef: DocumentReferenceOf(equiposPropios.first),
            ),
          );
        } else if (equiposPropios.length > 1) {
          snackBar(
            'Hay varios equipos asociados a tu usuario. Falta definir cuál es tu equipo activo.',
          );
        } else if (paraPartidos) {
          ConfirmDialog(
            title: 'Todavía no tenés equipo',
            message: 'Creá tu equipo para consultar sus partidos.',
            confirmText: 'Crear equipo',
            dismissText: 'Cancelar',
            onConfirm: () {
              context.push(crearequipo());
            },
          );
        } else {
          context.push(crearequipo());
        }
      }
    } else {
      context.push(Registro());
    }
  }

  cargarClima() {
    estadoClima = 'Consultando el clima…';
    climaNaranjo(
      outputAs: 'respuestaClima',
      onSuccess: (response) {
        if (response.dataStruct.current_weather.time.isSet &&
            response.dataStruct.current_weather.temperature.isSet) {
          estadoClima =
              'Clima en Naranjo: ${response.dataStruct.current_weather.temperature} °C';
        } else {
          estadoClima = 'Clima no disponible. Tocá para reintentar.';
        }
      },
      onFailure: () {
        estadoClima = 'Clima no disponible. Tocá para reintentar.';
      },
    );
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Soccer Flow',
        style: appBarTitle,
        color: primary,
        maxLines: 2,
        key: 'x0uo',
      ),
      defaultBackButton: false,
      backButtonColor: primary,
      backgroundColor: secondary,
      elevation: 2,
      centerTitle: false,
      toolbarHeight: 72,
      key: 'b65o',
    ),
    body: Column(
      children: [
        Expanded(
          Column(
            children: [
              Container(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                        left: 24,
                        top: 16,
                        right: 24,
                        bottom: 16,
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Soccer',
                            style: soccerBrand,
                            maxLines: 1,
                            autoSize: true,
                            minFontSize: 40,
                            outerAlignment: Alignment.center,
                            key: 'en8l',
                          ),
                          Text(
                            'FLOW',
                            style: soccerFlow,
                            maxLines: 1,
                            autoSize: true,
                            minFontSize: 40,
                            outerAlignment: Alignment.center,
                            key: 'd15t',
                          ),
                        ],
                        spacing: 8,
                        minSize: MainAxisSize.min,
                        outerAlignment: Alignment.center,
                        key: 'i555',
                      ),
                      color: primary,
                      borderRadius: BorderRadius.only(),
                      width: double.infinity,
                      outerAlignment: Alignment.topCenter,
                      key: 'tkxq',
                    ),
                    Container(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Text(
                            'Menu Principal',
                            style: titleMedium,
                            color: primary,
                            outerAlignment: Alignment.topLeft,
                            key: '4e1k',
                          ),
                          Text(
                            '¿Qué querés hacer hoy?',
                            style: bodyLarge,
                            color: primary,
                            outerAlignment: Alignment.topLeft,
                            key: 'sim3',
                          ),
                          Button(
                            'Reserva de cancha',
                            icon: IconSpec(
                              'sports_sharp',
                              size: 20,
                              color: primary,
                            ),
                            width: double.infinity,
                            height: 64,
                            color: secondary,
                            textColor: primary,
                            borderRadius: 24,
                            style: menuButton,
                            elevation: 0,
                            innerPadding: EdgeInsets.only(left: 16, right: 16),
                            translationKey: 'w5thd3l5',
                            outerAlignment: Alignment.bottomCenter,
                            onTap: () {
                              context.push(Canchas());
                            },
                            name: 'RESERVA',
                            key: '38zv',
                          ),
                          Button(
                            'Ver Equipos',
                            icon: IconSpec('group', size: 20, color: primary),
                            width: double.infinity,
                            height: 64,
                            color: secondary,
                            textColor: primary,
                            borderRadius: 24,
                            style: menuButton,
                            elevation: 0,
                            innerPadding: EdgeInsets.only(left: 16, right: 16),
                            translationKey: 'xa7v6vz1',
                            outerAlignment: Alignment.bottomCenter,
                            onTap: () {
                              context.push(Equipos());
                            },
                            name: 'EQUIPOS',
                            key: '53sp',
                          ),
                          Row(
                            children: [
                              Expanded(
                                Text(
                                  'Agenda de partidos',
                                  style: bodyLarge,
                                  color: primary,
                                  outerAlignment: Alignment.topLeft,
                                  key: 'aotf',
                                ),
                              ),
                              Text(
                                ' ',
                                style: bodyLarge,
                                color: primary,
                                visible: false,
                                outerAlignment: Alignment.topLeft,
                                name: 'HORADELPARTIDO',
                                key: 'vip6',
                              ),
                            ],
                            key: '49yk',
                          ),
                          Row(
                            children: [
                              Expanded(
                                Button(
                                  'Partidos',
                                  height: 56,
                                  textColor: info,
                                  style: titleSmall,
                                  elevation: 0,
                                  innerPadding: EdgeInsets.only(
                                    left: 16,
                                    right: 16,
                                  ),
                                  translationKey: '1y93ev57',
                                  onTap: () {
                                    context.push(
                                      Partidos(),
                                      outputAs: 'result',
                                    );
                                  },
                                  name: 'PARTIDOS',
                                  key: 'ro6d',
                                ),
                              ),
                              Expanded(
                                Button(
                                  'Mi Equipo',
                                  height: 56,
                                  textColor: info,
                                  style: titleSmall,
                                  elevation: 0,
                                  innerPadding: EdgeInsets.only(
                                    left: 16,
                                    right: 16,
                                  ),
                                  translationKey: 'f0uh595m',
                                  onTap: () {
                                    context.push(MiEquipo());
                                  },
                                  name: 'MIEQUIPO',
                                  key: '28h0',
                                ),
                              ),
                            ],
                            mainAxis: MainAxis.spaceEvenly,
                            spacing: 12,
                            key: 'vbx8',
                          ),
                          Text(
                            estadoClima,
                            onTap: () { cargarClima(); },
                            style: bodyMedium,
                            key: 'xfn1',
                          ),
                        ],
                        spacing: 16,
                        minSize: MainAxisSize.min,
                        key: 'a2cy',
                      ),
                      color: tertiary,
                      borderRadius: BorderRadius.only(
                        topLeft: 40,
                        topRight: 40,
                      ),
                      width: double.infinity,
                      key: '6lma',
                    ),
                  ],
                  minSize: MainAxisSize.min,
                  key: '0wbk',
                ),
                color: primary,
                width: double.infinity,
                key: 'dbt9',
              ),
            ],
            crossAxis: CrossAxis.stretch,
            scrollable: true,
            minSize: MainAxisSize.min,
            key: 's0jz',
          ),
        ),
        NavBarSoccer(key: 'rwuh'),
      ],
      crossAxis: CrossAxis.stretch,
      key: 'n6cv',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'hw92',
  );
}
