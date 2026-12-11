@Page(route: '/miEquipo', onlyAuthenticated: true)
class MiEquipo {
  bool tieneEquipo = false;
  bool consultaCompleta = false;
  bool perfilDisponible = false;
  bool tieneReferencia = false;
  List<equipos> equipoActual;
  List<users> perfilesConsultados;
  String estado = 'Consultando tu equipo…';
  onLoad() {
    cargarEquipo();
  }

  cargarEquipo() {
    consultaCompleta = false;
    tieneEquipo = false;
    perfilDisponible = false;
    tieneReferencia = false;
    equipoActual.clear();
    perfilesConsultados.clear();
    estado =
        'Consultando tu equipo… Si la consulta no termina, revisá la conexión o los permisos y reintentá.';
    FirestoreQuery(users, where: [FirestoreWhere('uid', '==', currentUser.uid)], singleTimeQuery: true, outputAs: 'perfilesEncontrados');
    perfilesConsultados = perfilesEncontrados;
    perfilesConsultados = perfilesConsultados.where((e) => (DocumentReferenceOf(e)) == currentUser.ref);
    if ((Count(perfilesConsultados)) == 0) {
      estado = 'Falta completar el perfil de tu cuenta para asociar un equipo.';
      consultaCompleta = true;
      return;
    }
    if (perfilesConsultados.first.equipoRef.isSet) {
      tieneReferencia = true;
    }
    if ((Count(perfilesConsultados)) > 0) {
      perfilDisponible = true;
      estado = 'Todavía no tenés un equipo asociado.';
    } else {
      estado = 'Falta completar el perfil de tu cuenta para asociar un equipo.';
    }
    FirestoreQuery(
      equipos,
      singleTimeQuery: true,
      outputAs: 'equiposConsultados',
    );
    for (final item in equiposConsultados) {
      if ((DocumentReferenceOf(item)) == perfilesConsultados.first.equipoRef) {
        equipoActual.add(item);
        tieneEquipo = true;
        estado = '';
        break;
      }
    }
    if (perfilDisponible && tieneReferencia && !tieneEquipo) {
      estado =
          'El equipo asociado ya no está disponible. Podés crear uno desde esta pantalla.';
    }
    consultaCompleta = true;
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text('Mi Equipo', style: appBarTitle, color: primary, key: 'btcz'),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver al inicio',
        onTap: () {
          context.push(HomePage(), allowBack: false);
        },
        key: 'hdby',
      ),
      actions: [
        IconButton(
          'refresh',
          size: 24,
          color: primary,
          buttonSize: 48,
          showLoadingIndicator: true,
          semanticLabel: 'Actualizar mi equipo',
          onTap: () {
            cargarEquipo();
          },
          key: 'hnrl',
        ),
      ],
      defaultBackButton: false,
      backgroundColor: secondary,
      key: 'ql6p',
    ),
    body: Column(
      query: FirestoreQuery(users, where: [FirestoreWhere('uid', '==', currentUser.uid)], singleDocument: true, hideOnEmpty: false),
      onDataChange: () { cargarEquipo(); },
      children: [
        Expanded(
          ListView(
            children: [
              Container(
                query: FirestoreQuery(equipos),
                onDataChange: () { cargarEquipo(); },
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Image(
                      'assets/imagen_2026-11-09_202007501.png',
                      isNetwork: false,
                      width: 64,
                      height: 64,
                      borderRadius: 8,
                      key: 'zfpt',
                    ),
                    Expanded(
                      Column(
                        children: [
                          Text(
                            'SOCCER',
                            style: titleLarge,
                            color: info,
                            key: 'm8qw',
                          ),
                          Text(
                            'FLOW',
                            style: titleLarge,
                            color: info,
                            key: 'pkxy',
                          ),
                        ],
                        crossAxis: CrossAxis.start,
                        minSize: MainAxisSize.min,
                        key: 'dvtr',
                      ),
                    ),
                  ],
                  spacing: 16,
                  key: 'ez2i',
                ),
                color: primary,
                borderRadius: 24,
                key: '8bzc',
              ),
              Text(
                estado,
                style: bodyMedium,
                color: secondaryText,
                visible: !(tieneEquipo ?? false),
                key: '79qt',
              ),
              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon('groups', color: primary, key: 'tq66'),
                        Expanded(
                          Text(
                            equipoActual.first.nombre,
                            style: titleLarge,
                            color: primary,
                            key: '8t1v',
                          ),
                        ),
                      ],
                      spacing: 12,
                      key: 'new5',
                    ),
                    Text(
                      equipoActual.first.ciudad,
                      style: bodyMedium,
                      color: secondaryText,
                      key: 'kayt',
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon('group', color: primary, key: 'x1pg'),
                              Expanded(
                                Text(
                                  'Integrantes',
                                  style: titleMedium,
                                  color: primary,
                                  key: '6er4',
                                ),
                              ),
                              Text(
                                equipoActual.first.cantidadMiembros,
                                style: titleLarge,
                                color: primary,
                                key: 'amw3',
                              ),
                            ],
                            spacing: 12,
                            key: 'wvda',
                          ),
                          Text(
                            'Capitán: ${equipoActual.first.capitan}',
                            style: bodyMedium,
                            color: primary,
                            key: 'zyg3',
                          ),
                          Text(
                            'Portero: ${equipoActual.first.portero}',
                            style: bodyMedium,
                            color: primary,
                            key: 'ysvd',
                          ),
                        ],
                        crossAxis: CrossAxis.stretch,
                        spacing: 12,
                        minSize: MainAxisSize.min,
                        key: '2l4n',
                      ),
                      color: secondary,
                      borderRadius: 18,
                      key: 'ep2w',
                    ),
                    Button(
                      'Ver partidos',
                      width: double.infinity,
                      height: 52,
                      textColor: info,
                      borderRadius: 24,
                      translationKey: 't0d01d8v',
                      onTap: () {
                        context.push(
                          DetallesEquipos(
                            equipoRef: DocumentReferenceOf(equipoActual.first),
                          ),
                        );
                      },
                      key: 'lg93',
                    ),
                    Button(
                      'Editar equipo',
                      variant: ButtonVariant.outlined,
                      width: double.infinity,
                      height: 52,
                      borderRadius: 24,
                      translationKey: '6r6gepqf',
                      visible:
                          equipoActual.first.ownerId == currentUser.uid ??
                          false,
                      onTap: () {
                        context.push(
                          crearequipo(
                            equipoRef: DocumentReferenceOf(equipoActual.first),
                          ),
                        );
                      },
                      key: 'fcmu',
                    ),
                    Text(
                      'Solo la persona que creó el equipo puede editarlo.',
                      style: bodySmall,
                      color: secondaryText,
                      visible:
                          equipoActual.first.ownerId != currentUser.uid ??
                          false,
                      key: 'xgsg',
                    ),
                  ],
                  crossAxis: CrossAxis.stretch,
                  spacing: 16,
                  minSize: MainAxisSize.min,
                  key: '5q6i',
                ),
                color: secondaryBackground,
                borderRadius: 24,
                visible: tieneEquipo ?? false,
                key: 'nj9h',
              ),
              Button(
                'Crear Equipo',
                width: double.infinity,
                height: 56,
                textColor: info,
                borderRadius: 24,
                translationKey: 'cl5crvdo',
                visible:
                    consultaCompleta && perfilDisponible && !tieneEquipo ??
                    false,
                onTap: () {
                  context.push(crearequipo());
                },
                key: 'giq7',
              ),
              Button(
                'Completar perfil',
                width: double.infinity,
                height: 52,
                textColor: info,
                translationKey: 'bcrd1ks7',
                visible: !tieneEquipo && !perfilDisponible ?? false,
                onTap: () {
                  context.push(Registro());
                },
                key: 'wdi2',
              ),
              Button(
                'Cerrar sesión',
                variant: ButtonVariant.outlined,
                width: double.infinity,
                height: 52,
                borderRadius: 24,
                elevation: 2,
                translationKey: 'mxrjg10k',
                onTap: () {
                  ConfirmDialog(
                    title: 'Cerrar sesión',
                    message: 'Vas a salir de tu cuenta de Soccer Flow.',
                    confirmText: 'Cerrar sesión',
                    dismissText: 'Cancelar',
                    onConfirm: () {
                      tieneEquipo = false;
                      consultaCompleta = false;
                      perfilDisponible = false;
                      estado = '';
                      equipoActual.clear();
                      perfilesConsultados.clear();
                      tieneReferencia = false;
                      appState.ultimoCodigoReserva = '';
                      Logout(disableAutoNavigate: true);
                      context.push(Login(), allowBack: false);
                    },
                  );
                },
                key: 'mwjr',
              ),
              LanguageSelector(
                dimensions: Dimensions(width: 200, height: 40),
                backgroundColor: secondaryBackground,
                borderColor: Color(0x00000000),
                borderRadius: 8,
                textStyle: TextStyle(style: bodyMedium),
                hideFlags: true,
                flagSize: 24,
                flagTextGap: 8,
                dropdownIconColor: secondaryText,
                key: 'zwvu',
              ),
            ],
            spacing: 20,
            padding: EdgeInsets.all(16),
            key: 'fnzm',
          ),
        ),
        NavBarSoccer(key: '8q0i'),
      ],
      crossAxis: CrossAxis.stretch,
      key: 'qvq7',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'pa9r',
  );
}
