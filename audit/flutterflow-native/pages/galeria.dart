@Page(route: '/galeria', onlyAuthenticated: true)
class Galeria {
  build() => Scaffold(
    appBar: AppBar(
      title: Text('Galería', style: appBarTitle, color: primary, key: 'vsem'),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver al inicio',
        onTap: () {
          context.safePop();
        },
        key: 'o1yc',
      ),
      actions: [IconButton('refresh', size: 24, color: primary, buttonSize: 48, semanticLabel: 'Actualizar galería', onTap: () { context.push(Galeria(), replaceRoute: true); }, key: 'd5kj')],
      defaultBackButton: false,
      backgroundColor: secondary,
      key: 'zce9',
    ),
    body: Column(
      children: [
        Text(
          'Si la lista no carga, revisá tu conexión o permisos y tocá actualizar para reintentar.',
          style: bodySmall,
          color: secondaryText,
          padding: EdgeInsets.all(16),
          key: 'ko82',
        ),
        Expanded(
          ListView(
            query: FirestoreQuery(
              galeria,
              orderBy: [FirestoreOrderBy('created_time', descending: true)],
            ),
            itemBuilder:
                (item) => Container(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Image(
                        FirestoreQuery(
                          galeria,
                          orderBy: [
                            FirestoreOrderBy('created_time', descending: true),
                          ],
                        ).imagen,
                        width: 56,
                        height: 56,
                        borderRadius: 8,
                        cached: false,
                        key: 'y6gn',
                      ),
                      Expanded(
                        Column(
                          children: [
                            Text(
                              FirestoreQuery(
                                galeria,
                                orderBy: [
                                  FirestoreOrderBy(
                                    'created_time',
                                    descending: true,
                                  ),
                                ],
                              ).titulo,
                              style: titleMedium,
                              color: primary,
                              key: '4v7p',
                            ),
                            Text(
                              FirestoreQuery(
                                galeria,
                                orderBy: [
                                  FirestoreOrderBy(
                                    'created_time',
                                    descending: true,
                                  ),
                                ],
                              ).descripcion,
                              style: bodyMedium,
                              color: primary,
                              key: 'b2jh',
                            ),
                          ],
                          crossAxis: CrossAxis.start,
                          spacing: 8,
                          minSize: MainAxisSize.min,
                          padding: EdgeInsets.only(left: 20),
                          key: 'itq0',
                        ),
                      ),
                      Icon(
                        'delete',
                        color: primary,
                        visible: esAdmin(currentUser.rol),
                        onTap: () {
                          FirestoreDelete(
                            DocumentReferenceOf(
                              FirestoreQuery(
                                galeria,
                                orderBy: [
                                  FirestoreOrderBy(
                                    'created_time',
                                    descending: true,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        key: 'nb1x',
                      ),
                    ],
                    spacing: 12,
                    key: 'z9ps',
                  ),
                  color: secondary,
                  borderRadius: 20,
                  key: '17s5',
                ),
            spacing: 12,
            padding: EdgeInsets.all(16),
            name: 'ListaEquipos',
            key: 'nvbg',
          ),
        ),
        Button(
          'Subir foto',
          height: 48,
          textColor: tertiary,
          fontWeight: FontWeight.w600,
          translationKey: '2exxvpq7',
          visible: esAdmin(currentUser.rol),
          padding: EdgeInsets.only(left: 16, right: 16),
          onTap: () {
            UploadData(
              destination: UploadDestination.firebase,
              actionName: 'UploadData_53t',
              showSnackBar: false,
              key: '4g0mj9sp',
            );
            FirestoreCreate(
              galeria,
              fields: {
                'imagen': ActionResult.uploadUrl('4g0mj9sp'),
                'titulo': 'Foto del complejo',
                'created_time': FieldValue.serverTimestamp(),
              },
            );
          },
          key: '3088',
        ),
        NavBarSoccer(key: 'zrbu'),
      ],
      crossAxis: CrossAxis.stretch,
      key: '57vr',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: '1wai',
  );
}
