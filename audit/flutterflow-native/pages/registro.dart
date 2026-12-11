@Page(route: '/registro')
class Registro {
  bool elegirCuenta = false;
  bool completarPerfil = false;
  bool recuperarPerfil = false;
  String uidObjetivo = '';
  String correoObjetivo = '';
  String mensaje = '';
  onLoad() {
    elegirCuenta = globalProperties.isUserLoggedIn;
  }

  volver() {
    if (globalProperties.isUserLoggedIn) {
      ConfirmDialog(
        title: 'Volver al acceso',
        message:
            'Para volver a Login se cerrará la sesión actual. Tu cuenta y tus datos se conservarán.',
        confirmText: 'Cerrar sesión',
        dismissText: 'Seguir aquí',
        onConfirm: () {
          uidObjetivo = '';
          correoObjetivo = '';
          completarPerfil = false;
          elegirCuenta = false;
          mensaje = '';
          appState.ultimoCodigoReserva = '';
          recuperarPerfil = false;
          Logout(disableAutoNavigate: true);
          context.push(Login(), allowBack: false);
        },
      );
    } else {
      context.push(Login(), allowBack: false);
    }
  }

  guardarDatosPerfil({String nombre, String telefono}) {
    if (globalProperties.isUserLoggedIn && currentUser.uid == uidObjetivo) {
      mensaje =
          'Esperando confirmación del perfil. Si no termina, revisá la conexión o los permisos y reintentá. La cuenta ya existe.';
      FirestoreQuery(
        users,
        where: [FirestoreWhere('uid', '==', uidObjetivo)],
        singleTimeQuery: true,
        singleDocument: true,
        outputAs: 'perfilObjetivo',
      );
      if (perfilObjetivo.isSet) {
        if ((DocumentReferenceOf(perfilObjetivo)) == currentUser.ref) {
          FirestoreUpdate(
            currentUser.ref,
            collection: users,
            fields: {
              'display_name':
                  perfilObjetivo.display_name.isSet
                      ? perfilObjetivo.display_name
                      : nombre,
              'phone_number':
                  perfilObjetivo.phone_number.isSet
                      ? perfilObjetivo.phone_number
                      : telefono,
            },
          );
          comprobarPerfil();
        } else {
          mensaje =
              'El perfil encontrado no corresponde al documento de esta cuenta. No se modificaron datos. Pedí a la administración que revise la asociación del perfil.';
        }
      } else {
        recuperarPerfil = true;
        mensaje =
            'No se encontró el perfil de esta cuenta. Ingresá su contraseña y reintentá para recuperar el perfil con el mismo usuario. Si el acceso sigue fallando, la administración debe revisar los permisos de perfiles.';
      }
    } else {
      mensaje = 'La sesión cambió. Elegí con qué cuenta querés continuar.';
      elegirCuenta = globalProperties.isUserLoggedIn;
      completarPerfil = false;
      uidObjetivo = '';
      correoObjetivo = '';
    }
  }

  comprobarPerfil() {
    FirestoreRead(users, currentUser.ref, outputAs: 'perfilConfirmado');
    if (perfilConfirmado.uid == uidObjetivo &&
        perfilConfirmado.display_name.isSet &&
        perfilConfirmado.phone_number.isSet) {
      mensaje = '';
      context.push(HomePage(), allowBack: false);
    } else {
      mensaje =
          'El perfil no quedó completo. Revisá los datos y reintentá guardar; no se creará otra cuenta.';
    }
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Soccer Flow',
        style: appBarTitle,
        color: primary,
        key: '9hwq',
      ),
      leading: IconButton(
        'arrow_back',
        size: 24,
        color: primary,
        buttonSize: 48,
        semanticLabel: 'Volver al acceso',
        onTap: () {
          volver();
        },
        key: '4txd',
      ),
      defaultBackButton: false,
      backgroundColor: secondary,
      centerTitle: false,
      key: 'mmqd',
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
                    Text('Soccer', style: compactBrand, key: 'df7c'),
                    Text('FLOW', style: compactFlow, key: 'yd51'),
                  ],
                  spacing: 8,
                  minSize: MainAxisSize.min,
                  key: 'l9dt',
                ),
                color: primary,
                width: double.infinity,
                key: 't6l7',
              ),
              Container(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Column(
                      children: [
                        Text(
                          'Ya hay una sesión activa',
                          style: titleMedium,
                          color: primary,
                          key: 'qzz8',
                        ),
                        Text(
                          LanguageText(es: 'Hay una sesión activa en este dispositivo.', en: 'There is an active session on this device.'),
                          style: bodyMedium,
                          color: secondaryText,
                          key: 'xw5s',
                        ),
                        Text(
                          'Para registrar a otra persona, primero elegí cerrar esta sesión. No se modificarán los datos de la cuenta actual.',
                          style: bodyMedium,
                          color: primary,
                          key: 'u5yn',
                        ),
                        Button(
                          'Cerrar sesión y registrar otra cuenta',
                          width: double.infinity,
                          height: 56,
                          textColor: info,
                          borderRadius: 24,
                          style: bodySmall,
                          translationKey: 'vlnngjho',
                          onTap: () {
                            appState.ultimoCodigoReserva = '';
                            recuperarPerfil = false;
                            Logout(disableAutoNavigate: true);
                            uidObjetivo = '';
                            correoObjetivo = '';
                            completarPerfil = false;
                            recuperarPerfil = false;
                            elegirCuenta = false;
                            mensaje = '';
                            ClearTextField('Correo');
                            ClearTextField('Contrasena');
                            ClearTextField('Nombre');
                            ClearTextField('Numero');
                            context.push(Registro(), allowBack: false);
                          },
                          key: '6j64',
                        ),
                        Button(
                          'Continuar con mi cuenta',
                          variant: ButtonVariant.outlined,
                          width: double.infinity,
                          height: 52,
                          borderRadius: 24,
                          translationKey: 'oqungo5r',
                          onTap: () {
                            uidObjetivo = currentUser.uid;
                            correoObjetivo = '';
                            mensaje =
                                'Consultando el perfil de tu cuenta. Si no termina, revisá la conexión o los permisos y reintentá.';
                            FirestoreQuery(
                              users,
                              where: [
                                FirestoreWhere('uid', '==', currentUser.uid),
                              ],
                              singleTimeQuery: true,
                              singleDocument: true,
                              outputAs: 'perfilSesion',
                            );
                            if (perfilSesion.isSet) {
                              correoObjetivo = perfilSesion.email;
                            }
                            if (perfilSesion.isSet &&
                                perfilSesion.display_name.isSet &&
                                perfilSesion.phone_number.isSet) {
                              context.push(HomePage(), allowBack: false);
                            } else {
                              ClearTextField('Correo');
                              ClearTextField('Contrasena');
                              ClearTextField('Nombre');
                              ClearTextField('Numero');
                              if (perfilSesion.isSet) {
                                SetFormField('Correo', correoObjetivo);
                                SetFormField(
                                  'Nombre',
                                  perfilSesion.display_name,
                                );
                                SetFormField(
                                  'Numero',
                                  perfilSesion.phone_number,
                                );
                              }
                              recuperarPerfil = !perfilSesion.isSet;
                              completarPerfil = true;
                              elegirCuenta = false;
                              mensaje =
                                  recuperarPerfil
                                      ? 'Falta el perfil. Ingresá el correo y la contraseña de esta misma cuenta para recuperarlo. Verificaremos que conserve el mismo usuario; no se creará otra cuenta.'
                                      : 'Completá únicamente el perfil de tu cuenta actual. No se creará otra cuenta.';
                            }
                          },
                          key: 'wcdj',
                        ),
                      ],
                      crossAxis: CrossAxis.stretch,
                      spacing: 12,
                      minSize: MainAxisSize.min,
                      visible: elegirCuenta ?? false,
                      key: 'bq3u',
                    ),
                    Form(
                      child: Column(
                        children: [
                          TextField(
                            label: 'Nombre',
                            hint: 'Ingrese su nombre',
                            labelTranslationKey: '79zewt5h',
                            hintTranslationKey: 'abq4di39',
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
                            width: double.infinity,
                            requiredMessage: 'Completá este campo',
                            pattern: '.*\\S.*',
                            patternMessage: 'Ingresá tu nombre',
                            name: 'Nombre',
                            key: 'laav',
                          ),
                          TextField(
                            label: 'Teléfono',
                            hint: 'Ingrese su numero',
                            labelTranslationKey: 'vxn53fls',
                            hintTranslationKey: 'ok1wgymw',
                            keyboard: Keyboard.phone,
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
                            width: double.infinity,
                            filter: '[0-9]',
                            requiredMessage: 'Completá este campo',
                            pattern: '^[0-9]+\$',
                            patternMessage: 'Ingresá tu teléfono',
                            name: 'Numero',
                            key: '2t0x',
                          ),
                          TextField(
                            label: 'Correo electrónico',
                            hint: 'Ingrese su correo electronico',
                            labelTranslationKey: 'z6ihwdzk',
                            hintTranslationKey: 'og8f3ytc',
                            keyboard: Keyboard.email,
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
                            readOnly: completarPerfil && !recuperarPerfil,
                            width: double.infinity,
                            requiredMessage: 'Completá este campo',
                            email: true,
                            emailMessage: 'Ingresá un correo válido',
                            name: 'Correo',
                            key: '692y',
                          ),
                          TextField(
                            label: 'Contraseña',
                            hint: 'Ingrese una contraseña',
                            labelTranslationKey: '97y76eqh',
                            hintTranslationKey: 'qwqzvsmv',
                            suffixIconColor: primary,
                            obscureText: true,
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
                            width: double.infinity,
                            minLength: 6,
                            minLengthMessage: 'Usá al menos 6 caracteres',
                            visible: !completarPerfil || recuperarPerfil,
                            name: 'Contrasena',
                            key: 'pmax',
                          ),
                          Button(
                            completarPerfil ? 'Guardar perfil' : 'Registrarme',
                            width: double.infinity,
                            height: 56,
                            textColor: info,
                            borderRadius: 24,
                            style: titleSmall,
                            visible: !(recuperarPerfil ?? false),
                            onTap: () {
                              if (globalProperties.isUserLoggedIn &&
                                  !completarPerfil) {
                                elegirCuenta = true;
                                mensaje =
                                    'Elegí con qué cuenta querés continuar antes de guardar datos.';
                              } else {
                                ValidateForm('formRegistro');
                                if (!completarPerfil) {
                                  mensaje =
                                      'Creando la cuenta. Esperá la confirmación antes de volver a enviar.';
                                  SignupEmailPassword(
                                    Correo.text,
                                    Contrasena.text,
                                    disableAutoNavigate: true,
                                    disableDefaultErrorSnackbar: true,
                                    outputAs: 'errorRegistro',
                                  );
                                  if (errorRegistro.isSet) {
                                    mensaje = errorRegistro;
                                    return;
                                  }
                                  if (globalProperties.isUserLoggedIn) {
                                    uidObjetivo = currentUser.uid;
                                    correoObjetivo = Correo.text;
                                    completarPerfil = true;
                                  }
                                }
                                guardarDatosPerfil(
                                  nombre: Nombre.text,
                                  telefono: Numero.text,
                                );
                              }
                            },
                            key: 'i44t',
                          ),
                          Button(
                            'Recuperar perfil',
                            width: double.infinity,
                            height: 56,
                            textColor: info,
                            borderRadius: 24,
                            translationKey: 'mjdcz5nm',
                            visible: recuperarPerfil ?? false,
                            onTap: () {
                              ValidateForm('formRegistro');
                              if (globalProperties.isUserLoggedIn &&
                                  currentUser.uid == uidObjetivo) {
                                correoObjetivo = Correo.text;
                                mensaje =
                                    'Verificando el acceso de tu cuenta para recuperar el perfil.';
                                LoginEmailPassword(
                                  correoObjetivo,
                                  Contrasena.text,
                                  disableAutoNavigate: true,
                                  disableDefaultErrorSnackbar: true,
                                  outputAs: 'errorRecuperacion',
                                );
                                if (errorRecuperacion.isSet) {
                                  mensaje = errorRecuperacion;
                                } else {
                                  guardarDatosPerfil(
                                    nombre: Nombre.text,
                                    telefono: Numero.text,
                                  );
                                }
                              } else {
                                elegirCuenta = globalProperties.isUserLoggedIn;
                                completarPerfil = false;
                                recuperarPerfil = false;
                                mensaje =
                                    'La sesión cambió. Volvé a elegir tu cuenta.';
                              }
                            },
                            key: 'kvwe',
                          ),
                        ],
                        crossAxis: CrossAxis.stretch,
                        spacing: 16,
                        minSize: MainAxisSize.min,
                        key: 'tf6q',
                      ),
                      visible: !(elegirCuenta ?? false),
                      name: 'formRegistro',
                      key: '1b1h',
                    ),
                    Text(
                      mensaje,
                      style: bodyMedium,
                      color: secondaryText,
                      visible: mensaje.isSet ?? false,
                      key: 'nur0',
                    ),
                  ],
                  crossAxis: CrossAxis.stretch,
                  spacing: 16,
                  minSize: MainAxisSize.min,
                  key: 'd2h0',
                ),
                color: tertiary,
                borderRadius: BorderRadius.only(topLeft: 40, topRight: 40),
                width: double.infinity,
                key: '0fdy',
              ),
            ],
            spacing: 8,
            minSize: MainAxisSize.min,
            key: 'boz1',
          ),
          color: primary,
          width: double.infinity,
          key: 'ht27',
        ),
      ],
      crossAxis: CrossAxis.stretch,
      scrollable: true,
      minSize: MainAxisSize.min,
      key: '8eui',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'uc7g',
  );
}
