@Page(route: '/equipos', onlyAuthenticated: true)
class Equipos {
  String busqueda = '';
  build() => Scaffold(
    appBar: AppBar(
      title: Text('Equipos', style: appBarTitle, color: primary, key: 'gyax'),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver al inicio',
        onTap: () {
          context.push(HomePage(), allowBack: false);
        },
        key: 'z9l6',
      ),
      defaultBackButton: false,
      backgroundColor: secondary,
      key: 't6zm',
    ),
    body: Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    TextField(
                      label: 'Buscar equipo',
                      hint: 'Nombre exacto del equipo',
                      labelTranslationKey: 'azi9mugk',
                      hintTranslationKey: 'c7cgf783',
                      style: bodyMedium,
                      color: primaryText,
                      hintColor: secondaryText,
                      labelColor: secondaryText,
                      borderColor: secondary,
                      borderRadius: 16,
                      fillColor: tertiary,
                      contentPadding: EdgeInsets.all(16),
                      onSubmitted: () {
                        Actions.refreshDatabaseRequest('ListaEquipos');
                      },
                      onChanged: (value) {
                        busqueda = value;
                      },
                      name: 'BuscarEquipo',
                      key: 'jrno',
                    ),
                  ),
                  IconButton(
                    'search',
                    size: 24,
                    color: info,
                    buttonSize: 48,
                    showLoadingIndicator: true,
                    semanticLabel: 'Buscar o reintentar',
                    onTap: () {
                      Actions.refreshDatabaseRequest('ListaEquipos');
                    },
                    key: 'lhb2',
                  ),
                ],
                spacing: 8,
                key: 'qv0y',
              ),
              Text(
                'Buscá por el nombre completo. Borrá el texto para ver todos los equipos.',
                style: bodySmall,
                color: info,
                key: 'r2ao',
              ),
            ],
            crossAxis: CrossAxis.stretch,
            spacing: 12,
            minSize: MainAxisSize.min,
            key: 'g6cr',
          ),
          color: primary,
          key: 'gbfa',
        ),
        Text(
          'Si la lista no carga, revisá tu conexión o permisos y tocá la lupa para reintentar.',
          style: bodySmall,
          color: secondaryText,
          padding: EdgeInsets.all(16),
          key: '97fn',
        ),
        Expanded(
          ListView(
            query: FirestoreQuery(
              equipos,
              where: [FirestoreWhere('nombre', '==', busqueda)],
              singleTimeQuery: true,
              ignoreEmptyValues: true,
            ),
            itemBuilder:
                (equipo) => Container(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon('groups', color: primary, key: 'mmx7'),
                      Expanded(
                        Column(
                          children: [
                            Text(
                              equipo.nombre,
                              style: titleMedium,
                              color: primary,
                              key: '6xto',
                            ),
                            Text(
                              '${equipo.cantidadMiembros} integrantes · ${equipo.ciudad}',
                              style: bodyMedium,
                              color: primary,
                              key: 'rj4h',
                            ),
                          ],
                          crossAxis: CrossAxis.start,
                          spacing: 8,
                          minSize: MainAxisSize.min,
                          padding: EdgeInsets.only(left: 20),
                          key: 'uacg',
                        ),
                      ),
                      Icon('chevron_right', color: primary, key: 'f4jn'),
                    ],
                    spacing: 12,
                    key: 'o0q7',
                  ),
                  color: secondary,
                  borderRadius: 20,
                  onTap: () {
                    context.push(DetallesEquipos(equipoRef: equipo.ref));
                  },
                  key: '5ban',
                ),
            spacing: 12,
            padding: EdgeInsets.all(16),
            name: 'ListaEquipos',
            key: 'kzdj',
          ),
        ),
        Button(
          'Mi Equipo',
          height: 48,
          textColor: tertiary,
          fontWeight: FontWeight.w600,
          translationKey: 'wzuklyvn',
          padding: EdgeInsets.only(left: 16, right: 16),
          onTap: () {
            context.push(MiEquipo(), allowBack: false);
          },
          key: '3fy2',
        ),
        NavBarSoccer(key: 'ksd5'),
      ],
      crossAxis: CrossAxis.stretch,
      key: '8mtp',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'd96e',
  );
}
