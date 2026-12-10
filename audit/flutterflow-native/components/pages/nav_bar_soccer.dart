@Component()
class NavBarSoccer {
  abrirMiEquipo() {
    if (!globalProperties.isUserLoggedIn) {
      context.push(Login(), allowBack: false);
    } else if (globalProperties.currentRoute != '/miEquipo') {
      context.push(MiEquipo(), allowBack: false);
    }
  }

  build() => Container(
    child: Container(
      padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 8),
      child: Row(
        children: [
          IconButton(
            'home',
            size: 30,
            color: primary,
            fillColor:
                (globalProperties.currentRoute == '/' || globalProperties.currentRoute == '/homePage') ? secondary : tertiary,
            borderRadius: 16,
            buttonSize: 48,
            semanticLabel: 'Inicio',
            onTap: () {
              if (globalProperties.currentRoute != '/' && globalProperties.currentRoute != '/homePage') {
                context.push(HomePage(), allowBack: false);
              }
            },
            key: '12y2',
          ),
          IconButton(
            'account_circle',
            size: 30,
            color: primary,
            fillColor:
                (globalProperties.currentRoute == '/miEquipo')
                    ? secondary
                    : tertiary,
            borderRadius: 16,
            buttonSize: 48,
            semanticLabel: 'Mi Equipo',
            onTap: () {
              abrirMiEquipo();
            },
            key: 'yw8a',
          ),
          IconButton(
            'sports_soccer',
            size: 30,
            color: primary,
            fillColor:
                (globalProperties.currentRoute == '/equipos')
                    ? secondary
                    : tertiary,
            borderRadius: 16,
            buttonSize: 48,
            semanticLabel: 'Equipos',
            onTap: () {
              if (globalProperties.currentRoute != '/equipos') {
                context.push(Equipos(), allowBack: false);
              }
            },
            key: 'kt8b',
          ),
        ],
        mainAxis: MainAxis.spaceBetween,
        key: 'u1ju',
      ),
      color: tertiary,
      width: double.infinity,
      height: 64,
      key: 'lkat',
    ),
    color: Color(0x00000000),
    key: 'ki8p',
  );
}
