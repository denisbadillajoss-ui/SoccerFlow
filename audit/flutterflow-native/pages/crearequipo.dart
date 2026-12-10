@Page(route: '/crearEquipo', onlyAuthenticated: true)
class crearequipo {
  final DocumentReference<equipos>? equipoRef;
  DocumentReference<equipos> equipoDestino;
  bool listo = false;
  bool cambiosSinGuardar = false;
  bool autorizado = false;
  bool asociacionValida = false;
  List<equipos> equiposPropios;
  List<equipos> equiposPrecargados;
  String estadoOperacion = '';
  onLoad() {
    cargarEdicion();
    if (equipoRef.isSet && listo) {
      SetFormField('Nombreequipo', equiposPrecargados.first.nombre);
      SetFormField('Ciudadsede', equiposPrecargados.first.ciudad);
      SetFormField('Capitan', equiposPrecargados.first.capitan);
      SetFormField('PORTERO', equiposPrecargados.first.portero);
      SetFormField('Numero', equiposPrecargados.first.cantidadMiembros);
    }
  }

  cargarEdicion() {
    listo = false;
    estadoOperacion =
        'Consultando el equipo. Si no se completa, revisá tu conexión o permisos y reintentá.';
    FirestoreQuery(
      equipos,
      where: [FirestoreWhere('ownerId', '==', currentUser.uid)],
      singleTimeQuery: true,
      outputAs: 'equiposEditables',
    );
    equiposPrecargados.clear();
    for (final item in equiposEditables) {
      if ((DocumentReferenceOf(item)) == equipoRef) {
        equiposPrecargados.add(item);
        listo = true;
        break;
      }
    }
    if (!equipoRef.isSet) {
      listo = true;
      estadoOperacion = '';
    } else if (listo) {
      equipoDestino = DocumentReferenceOf(equiposPrecargados.first);
      estadoOperacion = '';
    } else {
      estadoOperacion =
          'El equipo fue eliminado o no tenés permiso para editarlo. Volvé a Mi Equipo.';
    }
    cambiosSinGuardar = false;
  }

  salir() {
    if (cambiosSinGuardar) {
      ConfirmDialog(
        title: 'Descartar cambios',
        message: 'Tenés cambios sin guardar. ¿Querés volver a Mi Equipo?',
        confirmText: 'Descartar',
        dismissText: 'Seguir editando',
        onConfirm: () {
          context.push(MiEquipo(), allowBack: false);
        },
      );
    } else {
      context.push(MiEquipo(), allowBack: false);
    }
  }

  asociarEquipo() {
    estadoOperacion =
        'El equipo está guardado. Completando su asociación; si falla, reintentá con el mismo botón.';
    FirestoreUpdate(
      currentUser.ref,
      collection: users,
      fields: {'equipoRef': equipoDestino},
    );
    FirestoreRead(users, currentUser.ref, outputAs: 'perfilAsociado');
    if (perfilAsociado.equipoRef == equipoDestino) {
      cambiosSinGuardar = false;
      context.push(MiEquipo(), allowBack: false);
    } else {
      estadoOperacion =
          'El equipo está guardado, pero no se confirmó la asociación. Revisá tus permisos y reintentá; no se creará otro equipo.';
    }
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Soccer Flow',
        style: appBarTitle,
        color: primary,
        key: 'ejiy',
      ),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver a Mi Equipo',
        onTap: () {
          salir();
        },
        key: 'vw2e',
      ),
      defaultBackButton: false,
      backgroundColor: secondary,
      elevation: 2,
      centerTitle: false,
      key: 'ktaq',
    ),
    body: Column(
      children: [
        Container(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      equipoRef.isSet ? 'Editar' : 'Crear',
                      style: compactBrand,
                      key: 'uqob',
                    ),
                    Text(
                      'Equipo',
                      style: compactFlow,
                      color: info,
                      key: 'qiq5',
                    ),
                  ],
                  minSize: MainAxisSize.min,
                  key: 'co1g',
                ),
                color: primary,
                width: double.infinity,
                key: '9old',
              ),
              Container(
                padding: EdgeInsets.all(24),
                child: Form(
                  child: Column(
                    children: [
                      TextField(
                        label: 'Nombre del equipo',
                        hint: 'Los toros negros',
                        labelTranslationKey: 'y8i5zfk7',
                        hintTranslationKey: 'aeezfmhw',
                        maxLines: 1,
                        style: bodyLarge,
                        color: primaryText,
                        hintStyle: labelMedium,
                        hintColor: secondaryText,
                        labelStyle: labelMedium,
                        labelColor: secondaryText,
                        errorColor: error,
                        borderColor: alternate,
                        borderRadius: 24,
                        focusBorderColor: primary,
                        errorBorderColor: error,
                        fillColor: secondaryBackground,
                        contentPadding: EdgeInsets.all(16),
                        cursorColor: primary,
                        enabled: listo,
                        width: double.infinity,
                        requiredMessage: 'Completá este campo',
                        pattern: '.*\\S.*',
                        patternMessage: 'Ingresá un dato válido',
                        onChanged: () {
                          cambiosSinGuardar = true;
                        },
                        name: 'Nombreequipo',
                        key: 'apml',
                      ),
                      TextField(
                        label: 'Ciudad / sede',
                        hint: 'Cartago',
                        labelTranslationKey: 'wwqgp1ji',
                        hintTranslationKey: 'ni7ko518',
                        maxLines: 1,
                        style: bodyLarge,
                        color: primaryText,
                        hintStyle: labelMedium,
                        hintColor: secondaryText,
                        labelStyle: labelMedium,
                        labelColor: secondaryText,
                        errorColor: error,
                        borderColor: alternate,
                        borderRadius: 24,
                        focusBorderColor: primary,
                        errorBorderColor: error,
                        fillColor: secondaryBackground,
                        contentPadding: EdgeInsets.all(16),
                        cursorColor: primary,
                        enabled: listo,
                        width: double.infinity,
                        requiredMessage: 'Completá este campo',
                        pattern: '.*\\S.*',
                        patternMessage: 'Ingresá un dato válido',
                        onChanged: () {
                          cambiosSinGuardar = true;
                        },
                        name: 'Ciudadsede',
                        key: '5bnx',
                      ),
                      TextField(
                        label: 'Capitan del equipo',
                        hint: 'Ramirez',
                        labelTranslationKey: '8mg1ttqd',
                        hintTranslationKey: 'gxhafhgd',
                        maxLines: 1,
                        style: bodyLarge,
                        color: primaryText,
                        hintStyle: labelMedium,
                        hintColor: secondaryText,
                        labelStyle: labelMedium,
                        labelColor: secondaryText,
                        errorColor: error,
                        borderColor: alternate,
                        borderRadius: 24,
                        focusBorderColor: primary,
                        errorBorderColor: error,
                        fillColor: secondaryBackground,
                        contentPadding: EdgeInsets.all(16),
                        cursorColor: primary,
                        enabled: listo,
                        width: double.infinity,
                        requiredMessage: 'Completá este campo',
                        pattern: '.*\\S.*',
                        patternMessage: 'Ingresá un dato válido',
                        onChanged: () {
                          cambiosSinGuardar = true;
                        },
                        name: 'Capitan',
                        key: 'e2kh',
                      ),
                      TextField(
                        label: 'Portero del equipo',
                        hint: 'Colador Fernandez',
                        labelTranslationKey: 'mj35ljmo',
                        hintTranslationKey: 'zzrb9j0y',
                        maxLines: 1,
                        style: bodyLarge,
                        color: primaryText,
                        hintStyle: labelMedium,
                        hintColor: secondaryText,
                        labelStyle: labelMedium,
                        labelColor: secondaryText,
                        errorColor: error,
                        borderColor: alternate,
                        borderRadius: 24,
                        focusBorderColor: primary,
                        errorBorderColor: error,
                        fillColor: secondaryBackground,
                        contentPadding: EdgeInsets.all(16),
                        cursorColor: primary,
                        enabled: listo,
                        width: double.infinity,
                        requiredMessage: 'Completá este campo',
                        pattern: '.*\\S.*',
                        patternMessage: 'Ingresá un dato válido',
                        onChanged: () {
                          cambiosSinGuardar = true;
                        },
                        name: 'PORTERO',
                        key: 'z77f',
                      ),
                      TextField(
                        label: 'Cantidad de miembros actuales',
                        hint: '9',
                        labelTranslationKey: 'lmlssh6z',
                        hintTranslationKey: '12xbf869',
                        keyboard: Keyboard.number,
                        maxLines: 1,
                        style: bodyLarge,
                        color: primaryText,
                        hintStyle: labelMedium,
                        hintColor: secondaryText,
                        labelStyle: labelMedium,
                        labelColor: secondaryText,
                        errorColor: error,
                        borderColor: alternate,
                        borderRadius: 24,
                        focusBorderColor: primary,
                        errorBorderColor: error,
                        fillColor: secondaryBackground,
                        contentPadding: EdgeInsets.all(16),
                        cursorColor: primary,
                        enabled: listo,
                        width: double.infinity,
                        filter: '[0-9]',
                        requiredMessage: 'Completá este campo',
                        pattern: '^[1-9][0-9]*\$',
                        patternMessage: 'Ingresá un entero mayor que cero',
                        onChanged: () {
                          cambiosSinGuardar = true;
                        },
                        name: 'Numero',
                        key: '8h4c',
                      ),
                      Text(
                        estadoOperacion,
                        style: bodySmall,
                        color: secondaryText,
                        visible: estadoOperacion.isSet ?? false,
                        key: 'utw2',
                      ),
                      Button(
                        equipoRef.isSet ? 'Guardar cambios' : 'CREAR MI EQUIPO',
                        width: double.infinity,
                        height: 56,
                        textColor: info,
                        borderRadius: 24,
                        disabled: !listo,
                        style: titleSmall,
                        onTap: () {
                            ValidateForm('formEquipo');
                            estadoOperacion =
                                'Esperando la confirmación del guardado. Si no se completa, revisá tu conexión o permisos y reintentá. No crearemos otro equipo.';
                            FirestoreRead(
                              users,
                              currentUser.ref,
                              outputAs: 'perfilGuardar',
                            );
                            FirestoreQuery(
                              equipos,
                              singleTimeQuery: true,
                              outputAs: 'equiposVerificados',
                            );
                            autorizado = false;
                            asociacionValida = false;
                            equiposPropios.clear();
                            for (final item in equiposVerificados) {
                              if (item.ownerId == currentUser.uid) {
                                equiposPropios.add(item);
                                if ((DocumentReferenceOf(item)) == equipoRef) {
                                  autorizado = true;
                                }
                              }
                              if ((DocumentReferenceOf(item)) ==
                                  perfilGuardar.equipoRef) {
                                asociacionValida = true;
                              }
                            }
                            if (equipoRef.isSet) {
                              if (autorizado) {
                                FirestoreUpdate(
                                  equipoRef,
                                  collection: equipos,
                                  fields: {
                                    'nombre': Nombreequipo.text,
                                    'ciudad': Ciudadsede.text,
                                    'capitan': Capitan.text,
                                    'portero': PORTERO.text,
                                    'cantidadMiembros': Numero.text,
                                  },
                                );
                                cambiosSinGuardar = false;
                                context.push(MiEquipo(), allowBack: false);
                              } else {
                                estadoOperacion =
                                    'El equipo fue eliminado o no tenés permiso para editarlo. Volvé a Mi Equipo.';
                              }
                            } else if (asociacionValida) {
                              estadoOperacion =
                                  'Ya tenés un equipo asociado. Podés editarlo desde Mi Equipo.';
                            } else if ((Count(equiposPropios)) > 1) {
                              estadoOperacion =
                                  'Hay varios equipos a tu nombre. La administración debe definir el equipo activo; no se creará otro.';
                            } else if ((Count(equiposPropios)) == 1) {
                              equipoDestino = DocumentReferenceOf(
                                equiposPropios.first,
                              );
                              asociarEquipo();
                            } else {
                              FirestoreCreate(
                                equipos,
                                fields: {
                                  'nombre': Nombreequipo.text,
                                  'ciudad': Ciudadsede.text,
                                  'capitan': Capitan.text,
                                  'portero': PORTERO.text,
                                  'cantidadMiembros': Numero.text,
                                  'ownerId': currentUser.uid,
                                  'created_time': FieldValue.serverTimestamp(),
                                },
                                documentId: currentUser.uid,
                                outputAs: 'equipoCreado',
                              );
                              equipoDestino = DocumentReferenceOf(equipoCreado);
                              asociarEquipo();
                            }
                        },
                        name: 'CREAR',
                        key: 'ph0t',
                      ),
                      Button(
                        'Reintentar carga',
                        variant: ButtonVariant.outlined,
                        width: double.infinity,
                        height: 48,
                        translationKey: '015fzco0',
                        visible: !(listo ?? false),
                        onTap: () {
                          cargarEdicion();
                          if (equipoRef.isSet && listo) {
                            SetFormField(
                              'Nombreequipo',
                              equiposPrecargados.first.nombre,
                            );
                            SetFormField(
                              'Ciudadsede',
                              equiposPrecargados.first.ciudad,
                            );
                            SetFormField(
                              'Capitan',
                              equiposPrecargados.first.capitan,
                            );
                            SetFormField(
                              'PORTERO',
                              equiposPrecargados.first.portero,
                            );
                            SetFormField(
                              'Numero',
                              equiposPrecargados.first.cantidadMiembros,
                            );
                          }
                        },
                        key: 'nyy4',
                      ),
                    ],
                    crossAxis: CrossAxis.stretch,
                    spacing: 16,
                    minSize: MainAxisSize.min,
                    padding: EdgeInsets.all(24),
                    key: 'c1b2',
                  ),
                  name: 'formEquipo',
                  key: 'ovqc',
                ),
                color: tertiary,
                borderRadius: BorderRadius.only(topLeft: 40, topRight: 40),
                width: double.infinity,
                key: 'yubf',
              ),
            ],
            minSize: MainAxisSize.min,
            key: 'gpr9',
          ),
          color: primary,
          width: double.infinity,
          key: 'hs6e',
        ),
      ],
      crossAxis: CrossAxis.stretch,
      scrollable: true,
      minSize: MainAxisSize.min,
      key: '65h6',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    disableAndroidBackButton: true,
    key: 'o0yh',
  );
}
