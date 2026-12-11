# Soccer Flow

Aplicación existente de FlutterFlow para consultar canchas, equipos, partidos y galería, conectada con Firebase. Conserva su identidad verde oscuro, menta y crema. **Existen bloqueos funcionales y de seguridad; consultar [auditoría](AUDITORIA_PROYECTO.md) y [pruebas](INFORME_PRUEBAS.md).**

## Origen y versiones

- Proyecto real: `soccer-flow-2micvr`, rama visual `main` por instrucción del propietario. Exportación oficial completa con recursos; no se reconstruyó.
- Original preservado en `main` con `Initial commit - SoccerFlow FlutterFlow project`; cambios Git en `fix/soccerflow-audit`. Las ramas visual y Git son independientes.
- SDK probado: Flutter **3.47.8**, revisión `737ba8f885`, Dart **3.13.7**, provisto por FlutterFlow en Windows. No se garantiza otro SDK estable distinto.
- Restricción original: Dart `>=3.0.0 <4.0.0`. `pubspec.lock` conserva la resolución probada. Sin actualización masiva de dependencias.

## Instalación

Requiere Git, el SDK indicado y Chrome. Android requiere Android SDK; iOS requiere macOS/Xcode. Firebase Emulator Suite requiere Node y Java compatibles con su versión.

```sh
git clone https://github.com/denisbadillajoss-ui/SoccerFlow.git
cd SoccerFlow
git checkout fix/soccerflow-audit
flutter pub get
flutter doctor -v
```

`lib/main.dart` conecta al Firebase **soccerflow** original. No crear datos de prueba con esa entrada. Se conservaron las configuraciones públicas necesarias; no hay cuentas de servicio ni claves privadas incluidas.

Para probar de forma aislada:

```sh
npx --yes firebase-tools emulators:start --project demo-soccerflow-audit --only auth,firestore --config firebase.audit.json
```

Otra terminal:

```sh
flutter run -d chrome --target audit/main_demo.dart
```

La entrada demo usa exclusivamente `demo-soccerflow-audit`, Auth local `9099`, Firestore local `8080`, sin ejecutar la inicialización de producción. Las reglas son las exportadas: algunos recorridos fallan por los problemas documentados.

La entrada conserva la sesión demo al recargar. Para reiniciarla explícitamente, agregar `--dart-define=AUDIT_RESET_SESSION=true`. La recarga completa de pestaña queda pendiente de prueba interactiva; no confundirla con reabrir una pantalla.

## Pruebas

```sh
flutter analyze --no-pub
flutter test test/widget_test.dart
flutter test --platform chrome test/audit_browser_test.dart --reporter expanded --timeout 90s
node --test --test-concurrency=1 audit/firestore_rules.test.mjs
flutter build web
flutter build apk --debug
```

Los tests de navegador/reglas requieren los emuladores. Solo generan cuentas y documentos locales. `widget_test.dart` original solo comprueba el montaje básico de pruebas.

Este SDK Windows devuelve 404 para CanvasKit en el servidor de pruebas por separadores de ruta. `node audit/canvaskit_bridge.mjs <puerto-debug-Chrome> <ruta-SDK-Flutter> [archivo-console]` sirve los recursos instalados mediante CDP y recarga el iframe. No cambia SDK ni aplicación. Ver evidencia y límites en el informe.

Propuesta de reglas **no desplegada**:

```sh
npx --yes firebase-tools emulators:start --project demo-soccerflow-audit --only auth,firestore --config firebase.audit-proposed.json
```

Otra terminal PowerShell:

```powershell
$env:AUDIT_FIRESTORE_PORT='8081'
$env:AUDIT_AUTH_PORT='9098'
node --test --test-concurrency=1 audit/firestore_rules.test.mjs
flutter test --platform chrome test/audit_browser_test.dart --dart-define=AUDIT_PROPOSED_RULES=true --reporter expanded --timeout 90s
flutter run -d chrome --target audit/main_demo.dart --dart-define=AUDIT_PROPOSED_RULES=true
```

Resultado al 10 de diciembre de 2026: **139 casos automatizados, 132 aprobados y 7 fallidos**. Los siete fallos pertenecen a las reglas originales exportadas (6 directos y 1 registro en UI). Con la propuesta local pasan 109 casos de navegador y 10 de reglas. Web compila; análisis: 0 errores, 323 warnings y 206 info. Android no compila por ausencia de SDK. Hay 6 escenarios funcionales pendientes detallados en el informe; no se declara la app lista para producción.

## Estructura y funcionalidades

| Carpeta | Contenido |
|---|---|
| `lib/pages` | 11 páginas originales, NavBarSoccer generado |
| `lib/auth`, `lib/backend` | Auth, Firestore, modelos y API |
| `lib/flutter_flow` | Utilidades y rutas generadas |
| `lib/custom_code` | Código personalizado que ya existía |
| `assets` | Imágenes y recursos originales |
| `android`, `ios`, `web` | Plataformas exportadas |
| `firebase` | Reglas e índice originales, sin despliegue |
| `.flutterflow/export_manifest.json` | Identificación/inventario oficial de exportación |
| `test` | Pruebas de navegador y prueba original |
| `audit` | Herramientas, evidencia, propuesta y snapshot nativo |

Acceso/registro, equipos propios y seleccionados, búsqueda exacta, agenda de partidos, canchas, galería y clima Open-Meteo de Naranjo son los módulos existentes. La reserva completa y editar equipos dependen de desbloqueos indicados en la auditoría.

La continuación corrigió recuperación de perfil por el mismo UID, correo retenido de otra sesión, estado de perfil ausente, actualización de MiEquipo tras crear/editar y Partidos de Home hacia el equipo propio. Crear/editar el mismo equipo y cambiar de cuenta se probaron con emuladores y la propuesta local. El inventario registra 30 hallazgos: 17 corregidos en configuración nativa y 13 pendientes. Las reglas propuestas siguen sin desplegarse y confirmar reservas permanece deshabilitado.

## Sincronización con FlutterFlow

FlutterFlow Studio sigue siendo la fuente visual. Se editaron páginas/esquema/API en DSL y se guardaron con `fft push`, luego se exportó el código. **Edit File / apply_patch modificó configuración nativa, no Dart manual de producción.** No se hicieron correcciones manuales a `lib/`; el exportador sí reformateó archivos existentes.

Los tests, informes, reglas propuestas y entrada demo son archivos del repositorio; no agregan páginas/componentes en FlutterFlow. Snapshot nativo en `audit/flutterflow-native`. Futuras exportaciones pueden reemplazar README y el test básico: revisar diff y preservar esta rama. No desplegar reglas propuestas sin autorización explícita.
