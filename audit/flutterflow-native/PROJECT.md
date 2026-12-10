# Soccer Flow

## Pages

- HomePage `/`: pages/home_page.dart
- Login `/login` (initial): pages/login.dart
- Registro `/registro`: pages/registro.dart
- Canchas `/canchas`: pages/canchas.dart
- reservacancha `/reservacancha` (DocumentReference<canchas> canchaRef): pages/reservacancha.dart
- crearequipo `/crearEquipo` (DocumentReference<equipos> equipoRef): pages/crearequipo.dart
- Equipos `/equipos`: pages/equipos.dart
- DetallesEquipos `/detallesEquipos` (DocumentReference<equipos> equipoRef): pages/detalles_equipos.dart
- MiEquipo `/miEquipo`: pages/mi_equipo.dart
- Partidos `/partidos` (DocumentReference<equipos> equipoRef): pages/partidos.dart
- Galeria `/galeria`: pages/galeria.dart

## Components

### components/pages/

- NavBarSoccer: nav_bar_soccer.dart

## Action blocks

Reusable action chains, written as methods (scoped to their page or component) or as functions in action_blocks.dart (app-level). Call one from an action, e.g. `abrirMiEquipo(paraPartidos: ...);`

- abrirMiEquipo(bool paraPartidos): pages/home_page.dart (HomePage only)
- cargarClima(): pages/home_page.dart (HomePage only)
- volver(): pages/registro.dart (Registro only)
- guardarDatosPerfil(String nombre, String telefono): pages/registro.dart (Registro only)
- comprobarPerfil(): pages/registro.dart (Registro only)
- cargarCancha(): pages/reservacancha.dart (reservacancha only)
- cargarEdicion(): pages/crearequipo.dart (crearequipo only)
- salir(): pages/crearequipo.dart (crearequipo only)
- asociarEquipo(): pages/crearequipo.dart (crearequipo only)
- consultarEquipo(): pages/detalles_equipos.dart (DetallesEquipos only)
- cargarEquipo(): pages/mi_equipo.dart (MiEquipo only)
- abrirMiEquipo(): nav_bar_soccer.dart (NavBarSoccer only)

## Schema

schema.dart: structs ClimaNaranjo, ClimaNaranjoCurrentWeatherUnits, ClimaNaranjoCurrentWeather; Firestore collections users, equipos, canchas, reservas, partidos, galeria; app state ultimoCodigoReserva
firebase/firestore.rules: the collections' security rules, a block each (`./fft vocab firestore_rules`). Deploying them is a separate step the user approves.

## Theme

theme.dart: colors primary ... info; fonts Inter Tight / Inter; text styles displayLarge ... bodySmall + 7 custom (soccerBrand, soccerFlow, compactBrand, compactFlow, appBarTitle, menuButton, ...); tokens: 5 spacing, 4 radius, 4 shadow; dark mode off

## Design conventions

Computed from this project's 11 pages and 1 component. Match them in new screens and change them only when asked.

- Text styles by use: bodyMedium 28×, appBarTitle 11×, titleMedium 8×, bodySmall 6×.
- Page padding (outermost padding in the body): EdgeInsets.all(16) on 8 of 11 pages; EdgeInsets.all(24) on 5 of 11 pages.
- Gaps between children of a Column or Row (`spacing:`): 12 (13×), 8 (12×), 16 (9×).
- AppBar: every page has one; title style appBarTitle; background secondary.
- Buttons (24): fill primary (16 of 19); text titleSmall (8 of 11); radius 24 (15 of 24); elevation 0.
- Text fields (12): filled, outlined; fill secondaryBackground (11 of 12); label on 12 of 12, hint on 12 of 12.
- Components reused on 2 or more pages (use these before building a new one):
  - NavBarSoccer (6 pages): takes no parameters; root Container

## API calls

api.dart declares each call. Call one from an action by name, e.g. `climaNaranjo(outputAs: 'result');`, and read a response field (after ->) as `result.field`.

- climaNaranjo() GET -> ClimaNaranjo

## Settings

settings.dart: AppNames, FirebasePerformanceMonitoring, AppIcon, ErrorImage, Platforms, Splash, Permissions (2), 1 pub packages, 2 languages

## Translations

Languages: es, en (primary es; settings.dart `languages`). Each text's translation, by its es text: translations/en.dart (104 of 106 translated).

## Custom code

Call a custom function in any value or action by name, e.g. `esAdmin(rol)`.

- Widget QrReserva(String? data): custom_code/widgets/qr_reserva.dart
- Action copiarCodigo(String? codigo): custom_code/actions/copiar_codigo.dart
- Function esAdmin(String? rol) -> bool: custom_code/functions.dart
- Function formatoMarcador(int? golesLocal, int? golesVisita) -> String: custom_code/functions.dart
- Function fechaCorta(DateTime? fecha) -> String: custom_code/functions.dart
- Function codigoQrReserva(String? reservaId) -> String: custom_code/functions.dart
- Function etiquetaEstado(String? estado) -> String: custom_code/functions.dart
- Packages (add or remove in settings.dart): qr_flutter ^4.1.0
