@Page(route: '/canchas', onlyAuthenticated: true)
class Canchas {
  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Canchas y reservas',
        style: appBarTitle,
        color: primary,
        key: 'b38r',
      ),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver al inicio',
        onTap: () {
          context.push(HomePage(), allowBack: false);
        },
        key: 'fubw',
      ),
      actions: [
        IconButton(
          'refresh',
          size: 24,
          color: primary,
          buttonSize: 48,
          semanticLabel: 'Reintentar consultas',
          onTap: () {
            context.push(Canchas(), replaceRoute: true);
          },
          key: 'qz0c',
        ),
      ],
      defaultBackButton: false,
      backgroundColor: secondary,
      elevation: 2,
      centerTitle: false,
      key: 'uli3',
    ),
    body: Column(
      children: [
        Container(
          query: FirestoreQuery(
            canchas,
            where: [FirestoreWhere('activa', '==', true)],
            singleDocument: true,
            hideOnEmpty: false,
          ),
          child: Column(
            children: [
              Container(
                query: FirestoreQuery(
                  reservas,
                  where: [
                    FirestoreWhere('userId', '==', currentUser.uid),
                    FirestoreWhere('estado', '==', 'confirmada'),
                    FirestoreWhere(
                      'fecha',
                      '>=',
                      globalProperties.currentTimestamp,
                    ),
                  ],
                  orderBy: [FirestoreOrderBy('fecha')],
                  singleDocument: true,
                  hideOnEmpty: false,
                ),
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            Text(
                              (FirestoreQuery(
                                    reservas,
                                    where: [
                                      FirestoreWhere(
                                        'userId',
                                        '==',
                                        currentUser.uid,
                                      ),
                                      FirestoreWhere(
                                        'estado',
                                        '==',
                                        'confirmada',
                                      ),
                                      FirestoreWhere(
                                        'fecha',
                                        '>=',
                                        globalProperties.currentTimestamp,
                                      ),
                                    ],
                                    orderBy: [FirestoreOrderBy('fecha')],
                                    singleDocument: true,
                                    hideOnEmpty: false,
                                  ).isSet)
                                  ? (FirestoreQuery(
                                    reservas,
                                    where: [
                                      FirestoreWhere(
                                        'userId',
                                        '==',
                                        currentUser.uid,
                                      ),
                                      FirestoreWhere(
                                        'estado',
                                        '==',
                                        'confirmada',
                                      ),
                                      FirestoreWhere(
                                        'fecha',
                                        '>=',
                                        globalProperties.currentTimestamp,
                                      ),
                                    ],
                                    orderBy: [FirestoreOrderBy('fecha')],
                                    singleDocument: true,
                                    hideOnEmpty: false,
                                  ).canchaNombre)
                                  : 'Sin reservas próximas',
                              style: bodyMedium,
                              color: primaryText,
                              padding: EdgeInsets.only(left: 20),
                              outerAlignment: Alignment.centerLeft,
                              name: 'CANCHARESERVADA',
                              key: 'mkuo',
                            ),
                          ),
                          Icon(
                            'calendar_month',
                            color: primaryText,
                            padding: EdgeInsets.only(left: 50),
                            outerAlignment: Alignment.centerRight,
                            key: 'lch1',
                          ),
                        ],
                        key: 'xb4p',
                      ),
                      color: secondary,
                      borderRadius: 24,
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 5),
                      key: '24fk',
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            'access_time',
                            color: primaryText,
                            padding: EdgeInsets.only(left: 10),
                            outerAlignment: Alignment.centerRight,
                            key: 'qysr',
                          ),
                          Expanded(
                            Text(
                              (FirestoreQuery(
                                    reservas,
                                    where: [
                                      FirestoreWhere(
                                        'userId',
                                        '==',
                                        currentUser.uid,
                                      ),
                                      FirestoreWhere(
                                        'estado',
                                        '==',
                                        'confirmada',
                                      ),
                                      FirestoreWhere(
                                        'fecha',
                                        '>=',
                                        globalProperties.currentTimestamp,
                                      ),
                                    ],
                                    orderBy: [FirestoreOrderBy('fecha')],
                                    singleDocument: true,
                                    hideOnEmpty: false,
                                  ).isSet)
                                  ? (DateFormat(
                                    FirestoreQuery(
                                      reservas,
                                      where: [
                                        FirestoreWhere(
                                          'userId',
                                          '==',
                                          currentUser.uid,
                                        ),
                                        FirestoreWhere(
                                          'estado',
                                          '==',
                                          'confirmada',
                                        ),
                                        FirestoreWhere(
                                          'fecha',
                                          '>=',
                                          globalProperties.currentTimestamp,
                                        ),
                                      ],
                                      orderBy: [FirestoreOrderBy('fecha')],
                                      singleDocument: true,
                                      hideOnEmpty: false,
                                    ).fecha,
                                    'dd/MM',
                                  ))
                                  : '',
                              style: bodyMedium,
                              color: primaryText,
                              padding: EdgeInsets.only(left: 10),
                              outerAlignment: Alignment.centerLeft,
                              name: 'DIA',
                              key: 'wk8x',
                            ),
                          ),
                          Expanded(
                            Text(
                              (FirestoreQuery(
                                    reservas,
                                    where: [
                                      FirestoreWhere(
                                        'userId',
                                        '==',
                                        currentUser.uid,
                                      ),
                                      FirestoreWhere(
                                        'estado',
                                        '==',
                                        'confirmada',
                                      ),
                                      FirestoreWhere(
                                        'fecha',
                                        '>=',
                                        globalProperties.currentTimestamp,
                                      ),
                                    ],
                                    orderBy: [FirestoreOrderBy('fecha')],
                                    singleDocument: true,
                                    hideOnEmpty: false,
                                  ).isSet)
                                  ? ('${FirestoreQuery(reservas, where: [FirestoreWhere('userId', '==', currentUser.uid), FirestoreWhere('estado', '==', 'confirmada'), FirestoreWhere('fecha', '>=', globalProperties.currentTimestamp)], orderBy: [FirestoreOrderBy('fecha')], singleDocument: true, hideOnEmpty: false).horaInicio} - ${FirestoreQuery(reservas, where: [FirestoreWhere('userId', '==', currentUser.uid), FirestoreWhere('estado', '==', 'confirmada'), FirestoreWhere('fecha', '>=', globalProperties.currentTimestamp)], orderBy: [FirestoreOrderBy('fecha')], singleDocument: true, hideOnEmpty: false).horaFin}')
                                  : '',
                              style: bodyMedium,
                              color: primaryText,
                              padding: EdgeInsets.only(left: 20),
                              outerAlignment: Alignment.centerLeft,
                              name: 'HORA',
                              key: 'kkk0',
                            ),
                          ),
                        ],
                        key: 's5i5',
                      ),
                      color: tertiary,
                      borderRadius: 24,
                      width: double.infinity,
                      margin: EdgeInsets.only(top: 5),
                      outerAlignment: Alignment.topCenter,
                      key: 'hb0b',
                    ),
                  ],
                  mainAxis: MainAxis.center,
                  outerAlignment: Alignment.center,
                  key: 'ojbq',
                ),
                color: primary,
                borderRadius: BorderRadius.only(),
                width: double.infinity,
                outerAlignment: Alignment.topCenter,
                name: 'ProximaReserva',
                key: 'wu38',
              ),
              Container(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Text(
                      (FirestoreQuery(
                            canchas,
                            where: [FirestoreWhere('activa', '==', true)],
                            singleDocument: true,
                            hideOnEmpty: false,
                          ).isSet)
                          ? 'Canchas Disponibles:'
                          : 'Sin canchas disponibles',
                      style: bodyMedium,
                      outerAlignment: Alignment.topCenter,
                      key: 'ij3b',
                    ),
                    ListView(
                      query: FirestoreQuery(
                        canchas,
                        where: [FirestoreWhere('activa', '==', true)],
                      ),
                      itemBuilder:
                          (item) => ListTile(
                            title:
                                FirestoreQuery(
                                  canchas,
                                  where: [FirestoreWhere('activa', '==', true)],
                                ).nombre,
                            subtitle:
                                '${FirestoreQuery(canchas, where: [FirestoreWhere('activa', '==', true)]).ubicacion} · Precio: ${NumberFormat(FirestoreQuery(canchas, where: [FirestoreWhere('activa', '==', true)]).precio, NumberStyle.decimal, decimals: 2)} · ${FirestoreQuery(canchas, where: [FirestoreWhere('activa', '==', true)]).descripcion}',
                            trailingIcon: 'arrow_forward_ios_rounded',
                            color: secondary,
                            borderRadius: 12,
                            contentPadding: EdgeInsets.all(16),
                            titleColor: primary,
                            titleThemeStyle: ThemeStyle.titleMedium,
                            subtitleThemeStyle: ThemeStyle.labelMedium,
                            subtitleColor: primary,
                            onTap: () {
                              context.push(
                                reservacancha(
                                  canchaRef: DocumentReferenceOf(
                                    FirestoreQuery(
                                      canchas,
                                      where: [
                                        FirestoreWhere('activa', '==', true),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            key: 'uvi9',
                          ),
                      shrinkWrap: true,
                      scrollPhysics: ScrollPhysics.never,
                      key: 'i6g9',
                    ),
                  ],
                  key: '3pfk',
                ),
                color: tertiary,
                borderRadius: BorderRadius.only(topLeft: 40, topRight: 40),
                width: double.infinity,
                key: 'a6zi',
              ),
            ],
            key: 'aedd',
          ),
          color: primary,
          width: double.infinity,
          name: 'CanchasActivas',
          key: 'rbji',
        ),
      ],
      crossAxis: CrossAxis.stretch,
      scrollable: true,
      minSize: MainAxisSize.min,
      outerAlignment: Alignment.topCenter,
      key: 'vdun',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'wdpp',
  );
}
