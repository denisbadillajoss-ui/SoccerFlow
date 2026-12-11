@Page(route: '/login', initial: true)
class Login {
  onLoad() {
    if (globalProperties.isUserLoggedIn) {
      context.push(HomePage(), allowBack: false);
    }
  }

  build() => Scaffold(
    appBar: AppBar(
      title: Text(
        'Soccer Flow',
        style: appBarTitle,
        color: primary,
        maxLines: 2,
        key: 'njhd',
      ),
      defaultBackButton: false,
      backButtonColor: primary,
      backgroundColor: secondary,
      elevation: 2,
      centerTitle: false,
      toolbarHeight: 72,
      key: 'l8rk',
    ),
    body: Column(
      children: [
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
                          style: compactBrand,
                          maxLines: 1,
                          autoSize: true,
                          minFontSize: 40,
                          outerAlignment: Alignment.center,
                          key: '2ov6',
                        ),
                        Text(
                          'FLOW',
                          style: compactFlow,
                          maxLines: 1,
                          autoSize: true,
                          minFontSize: 40,
                          outerAlignment: Alignment.center,
                          key: 'odm2',
                        ),
                      ],
                      spacing: 8,
                      minSize: MainAxisSize.min,
                      outerAlignment: Alignment.center,
                      key: 'yclt',
                    ),
                    color: primary,
                    borderRadius: BorderRadius.only(),
                    width: double.infinity,
                    outerAlignment: Alignment.topCenter,
                    key: 'vjdd',
                  ),
                  Container(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        TextField(
                          label: 'Correo electrónico',
                          hint: 'Ingrese su correo electronico',
                          labelTranslationKey: 'p48ixhn1',
                          hintTranslationKey: 'v08oyajh',
                          prefixIcon: 'email',
                          prefixIconColor: primary,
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
                          borderRadius: 8,
                          focusBorderColor: primary,
                          errorBorderColor: error,
                          fillColor: secondaryBackground,
                          contentPadding: EdgeInsets.all(16),
                          cursorColor: primary,
                          width: double.infinity,
                          name: 'Correo',
                          key: '8ocn',
                        ),
                        TextField(
                          label: 'Contraseña',
                          hint: 'Ingrese su Contraseña',
                          labelTranslationKey: 'b29vv7d5',
                          hintTranslationKey: 'f0jm0uz8',
                          prefixIcon: 'lock',
                          prefixIconColor: primary,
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
                          borderRadius: 8,
                          focusBorderColor: primary,
                          errorBorderColor: error,
                          fillColor: secondaryBackground,
                          contentPadding: EdgeInsets.all(16),
                          cursorColor: primary,
                          width: double.infinity,
                          name: 'Contrasena',
                          key: 'exog',
                        ),
                        Row(
                          children: [
                            Expanded(Button(
                              'Entrar',
                              icon: IconSpec('login', size: 18, color: info),
                              width: double.infinity,
                              height: 56,
                              textColor: info,
                              borderRadius: 24,
                              style: titleSmall,
                              elevation: 0,
                              innerPadding: EdgeInsets.only(left: 4, right: 4),
                              iconPadding: EdgeInsets.only(right: 4),
                              translationKey: 'xpczt6a5',
                              onTap: () {
                                if (Correo.text == '' ||
                                    Contrasena.text == '') {
                                  snackBar('Ingresá tu correo y contraseña.');
                                  return;
                                }
                                appState.ultimoCodigoReserva = '';
                                LoginEmailPassword(
                                  Correo.text,
                                  Contrasena.text,
                                  disableAutoNavigate: true,
                                  disableDefaultErrorSnackbar: true,
                                  outputAs: 'errorAcceso',
                                );
                                if (errorAcceso.isSet) {
                                  snackBar(errorAcceso);
                                } else if (globalProperties.isUserLoggedIn) {
                                  context.push(HomePage(), allowBack: false);
                                } else {
                                  snackBar(
                                    'No se pudo iniciar sesión. Revisá tu correo y contraseña e intentá de nuevo.',
                                  );
                                }
                              },
                              key: 'wf5r',
                            )),
                            Expanded(Button(
                              'Registrarme',
                              icon: IconSpec(
                                'person_add',
                                size: 18,
                                color: info,
                              ),
                              width: double.infinity,
                              height: 56,
                              textColor: info,
                              borderRadius: 24,
                              style: titleSmall,
                              elevation: 0,
                              innerPadding: EdgeInsets.only(left: 4, right: 4),
                              iconPadding: EdgeInsets.only(right: 4),
                              translationKey: 'y97cxhtx',
                              onTap: () {
                                context.push(Registro());
                              },
                              key: '0yxk',
                            )),
                          ],
                          mainAxis: MainAxis.center,
                          spacing: 8,
                          key: 'hnab',
                        ),
                      ],
                      spacing: 16,
                      minSize: MainAxisSize.min,
                      key: 'vpig',
                    ),
                    color: tertiary,
                    borderRadius: BorderRadius.only(topLeft: 40, topRight: 40),
                    width: double.infinity,
                    key: 'rk6k',
                  ),
                ],
                spacing: 8,
                minSize: MainAxisSize.min,
                key: 'ygiy',
              ),
              color: primary,
              width: double.infinity,
              key: '7nfo',
            ),
          ],
          spacing: 8,
          minSize: MainAxisSize.min,
          outerAlignment: Alignment.topCenter,
          key: '35lb',
        ),
      ],
      crossAxis: CrossAxis.stretch,
      spacing: 8,
      scrollable: true,
      minSize: MainAxisSize.min,
      key: 'ordg',
    ),
    backgroundColor: primaryBackground,
    safeAreaEdges: SafeAreaEdges(top: true, bottom: true),
    key: 'wa6s',
  );
}
