@Page(route: '/partidos', onlyAuthenticated: true)
class Partidos {
  final DocumentReference<equipos>? equipoRef;
  build() => Scaffold(
    appBar: AppBar(
      title: Text('Partidos', style: appBarTitle, color: primary, key: 'fq1d'),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver al inicio',
        onTap: () {
          context.safePop();
        },
        key: '21pq',
      ),
      actions: [IconButton('refresh', size: 24, color: primary, buttonSize: 48, semanticLabel: 'Actualizar partidos', onTap: () { Actions.refreshDatabaseRequest('ListaPartidos'); }, key: '5dqb')],
      defaultBackButton: false,
      backgroundColor: secondary,
      key: 'zoh8',
    ),
    body: Column(
      children: [
        Text(
          'Si la lista no carga, revisá tu conexión o permisos y tocá actualizar para reintentar.',
          style: bodySmall,
          color: secondaryText,
          padding: EdgeInsets.all(16),
          key: 'jutf',
        ),
        Expanded(
          ListView(
            query: FirestoreQuery(
              partidos,
              orderBy: [FirestoreOrderBy('fecha')],
              singleTimeQuery: true,
            ),
            itemBuilder:
                (item) => Container(
                  visible: !equipoRef.isSet || (FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).equipoLocalRef) == equipoRef || (FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).equipoVisitaRef) == equipoRef?? false,
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon('sports_soccer', color: primary, key: 'ld3d'),
                      Expanded(
                        Column(
                          children: [
                            Text(
                              ((FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).estado) == 'finalizado') ? (formatoMarcador(FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).golesLocal, FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).golesVisita)) : (etiquetaEstado(FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).estado)),
                              style: titleMedium, color: primary, key: 'otpd',
                            ),
                            Text('Equipo local', style: bodyMedium, color: primary,
                              onTap: () { context.push(DetallesEquipos(equipoRef: FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).equipoLocalRef)); }, key: 'rimt'),
                            Text((FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).equipoVisitaRef.isSet) ? 'Equipo visitante' : 'Rival por definir', style: bodyMedium, color: primary,
                              onTap: () {
                                if (FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).equipoVisitaRef.isSet) {
                                  context.push(DetallesEquipos(equipoRef: FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).equipoVisitaRef));
                                } else {
                                  snackBar('Este partido todavía no tiene un rival asignado.');
                                }
                              }, key: 'hgii'),
                            Text(
                              '${fechaCorta(FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).fecha)} · ${FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).hora} · ${etiquetaEstado(FirestoreQuery(partidos, orderBy: [FirestoreOrderBy('fecha')], singleTimeQuery: true).estado)}',
                              style: bodyMedium,
                              color: primary,
                              key: 'h2vk',
                            ),
                          ],
                          crossAxis: CrossAxis.start,
                          spacing: 8,
                          minSize: MainAxisSize.min,
                          padding: EdgeInsets.only(left: 20),
                          key: 'tim4',
                        ),
                      ),
                      Icon(
                        'check_circle',
                        color: primary,
                        visible: esAdmin(currentUser.rol),
                        onTap: () {
                          FirestoreUpdate(
                            DocumentReferenceOf(
                              FirestoreQuery(
                                partidos,
                                orderBy: [FirestoreOrderBy('fecha')],
                                singleTimeQuery: true,
                              ),
                            ),
                            collection: partidos,
                            fields: {'estado': 'finalizado'},
                          );
                          Actions.refreshDatabaseRequest('ListaPartidos');
                        },
                        key: 'as4a',
                      ),
                    ],
                    spacing: 12,
                    key: 'cane',
                  ),
                  color: secondary,
                  borderRadius: 20,
                  key: 'eq83',
                ),
            spacing: 12,
            padding: EdgeInsets.all(16),
            name: 'ListaPartidos',
            key: 'eo7n',
          ),
        ),
        Button(
          'Ver galería',
          height: 48,
          textColor: tertiary,
          fontWeight: FontWeight.w600,
          translationKey: 'rdwtnbr5',
          padding: EdgeInsets.only(left: 16, right: 16),
          onTap: () {
            context.push(Galeria(), allowBack: false);
          },
          key: 'mhtc',
        ),
        NavBarSoccer(key: 'nzvo'),
      ],
      crossAxis: CrossAxis.stretch,
      key: 'mwaw',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'mwa5',
  );
}
