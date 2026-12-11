# Informe de pruebas — Soccer Flow

Actualizado el **10 de diciembre de 2026**. Entorno Windows, Flutter 3.47.8/Dart 3.13.7 y Chrome 158.0.8127.108. Firebase Emulator Suite usa exclusivamente `demo-soccerflow-audit`. No se crearon cuentas, reservas ni registros de prueba en producción. Evidencia actual en `audit/evidence/continuation-20261210`; se conservan los logs anteriores, incluidos fallos.

## Resultados consolidados

**139 casos automatizados: 132 aprobados y 7 fallidos**, sin sumar reintentos. Los siete fallos corresponden a las **reglas exportadas originales**, que no se modificaron ni desplegaron. La propuesta de reglas y los recorridos comprobados con ella pasan; esto no confirma el estado de producción ni habilita reservas.

| Grupo | Aprobadas | Fallidas | Evidencia |
|---|---:|---:|---|
| Navegador con propuesta: layout, formularios, auth, equipos, parámetros y retornos | 108 | 0 | browser-verified-final.txt |
| Recorrido continuo de cambio de cuenta y equipo seleccionado | 1 | 0 | integration-final.txt |
| Flujos UI con reglas originales exportadas | 8 | 1 | browser-original-final.txt |
| Seguridad/funcionalidad de reglas originales exportadas | 4 | 6 | rules-original.txt |
| Seguridad/funcionalidad de propuesta local | 10 | 0 | rules-proposed.txt |
| Test básico original | 1 | 0 | test-final.txt |
| **Total** | **132** | **7** | Reintentos históricos excluidos |

## Verificación técnica

| Prueba | Esperado | Obtenido | Estado | Evidencia / límite |
|---|---|---|---|---|
| flutter doctor -v | Entorno compatible | Web disponible; Android SDK ausente; C++ Windows incompleto; SDK custom de FlutterFlow | Fallida | doctor.txt |
| flutter --version | Identificar SDK | Flutter 3.47.8, Dart 3.13.7 | Aprobada | ../version.txt |
| flutter pub get | Resolver dependencias | Resolución exitosa, sin actualización masiva; lock conservado | Aprobada | ../test-initial.txt contiene resolución |
| flutter analyze --no-pub | Sin errores/advertencias | **0 errores, 323 warnings, 206 info; salida 1** | Fallida | analyze-final.txt; no se ocultan diagnósticos |
| flutter test --no-pub | Test básico | 1 aprobado; suite browser requiere otra invocación | Aprobada | test-final.txt; no equivale a prueba funcional |
| flutter devices | Dispositivo compatible | Chrome, Edge y Windows en CLI; runner FlutterFlow no reportó dispositivos | Aprobada | ../devices.txt |
| flutter build web --no-pub | Compilar app corregida | build/web generado | Aprobada | build-web-final.txt |
| build web con audit/main_demo.dart | Compilar entrada aislada | build/audit-web generado con propuesta local | Aprobada | build-demo-web.txt; no es versión de producción |
| flutter build apk --debug --no-pub | Generar APK | Android SDK no disponible | Fallida | build-apk.txt; no llegó a compilar |
| Compilación iOS | Entorno Xcode | No disponible en Windows | No ejecutada | No hay entorno compatible |
| fft check/status/diff | Configuración válida y guardada | Sin cambios ni advertencias pendientes | Aprobada | native-final.txt; validación nativa separada de ejecución |

No se reescribieron archivos generados para suprimir lints. `analysis_options.yaml` excluye únicamente el snapshot de DSL `audit/flutterflow-native`, que fft interpreta y no es Dart compilable. Aplicación, tests y entrada demo permanecen analizados.

## Navegador: distribución y flujos

**92 casos de layout**: 88 (11 páginas × 8 tamaños), 3 formularios con teclado simulado de 250 px y escala 1.5, y 1 MiEquipo sin equipo con acceso a crear/cerrar sesión. Pasaron los 92, capturando excepciones de renderizado con `tester.takeException()`.

Tamaños lógicos: **320×568, 360×640, 375×667, 390×844, 393×852, 412×915, 430×932 y 768×1024**.

Páginas: Login, Registro, HomePage, MiEquipo, Equipos, DetallesEquipos, crearequipo, Canchas, reservacancha, Partidos y Galeria. Partidos/Galeria se probaron sin filas pobladas en estos fixtures: ese resultado no verifica partidos o imágenes reales de producción.

Los restantes **16 casos** de la suite de 108:

| Caso / página | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|
| Login → Home → logout confirmado → privado | Auth correcto y bloqueo tras salir | Login al intentar volver a privado | Aprobada |
| Registro con sesión: continuar | Conservar UID/perfil | Mismo UID y documento sin cambios | Aprobada |
| Registro con sesión: otra cuenta | Cierre explícito y formulario limpio | Sin sesión ni código privado anterior | Aprobada |
| Registro vacío/inválido | Sin crear ni navegar | Validaciones detienen envío | Aprobada |
| Registro nuevo | Cuenta/perfil mismo UID, nombre y teléfono, Home al confirmar | Escritura y datos confirmados | Aprobada con propuesta |
| Correo duplicado | Error real, sin nueva sesión | Error de Auth y Registro visible | Aprobada |
| Credenciales incorrectas | Error y permanencia Login | Sin sesión; error visible | Aprobada |
| MiEquipo largo, 320×568, escala 1.5 y NavBar | Editar/partidos/logout accesibles, tres rutas sin apilar | Acciones y rutas comprobadas | Aprobada |
| Buscar → detalle → regreso | Referencia seleccionada y origen | Búsqueda exacta excluye otro equipo; vuelve a Equipos | Aprobada |
| Detalle sin referencia | Explicación y retorno seguro | Mensaje y Home sin historial | Aprobada |
| Detalle eliminado | Explicación y retorno seguro | Mensaje y Home | Aprobada |
| Reserva sin cancha | Explicación y salida | Regresa a Canchas | Aprobada |
| MiEquipo sin documento de perfil | Sin excepción nula, recuperación accesible | Mensaje, botón pulsado y Registro | Aprobada |
| Crear → asociar → editar → reabrir MiEquipo | Mismo ID/documento, interfaz actualizada | Equipo único por propietario y cambios persistidos en Firestore | Aprobada con propuesta |
| Recuperar perfil faltante | Mismo UID; sin Create Account | Documento recuperado con mismo UID y datos | Aprobada con propuesta |
| Recuperar usando credenciales de otra cuenta | No sobrescribir su perfil | Datos intactos; diferencia de UID detiene guardado | Aprobada |

La prueba integrada adicional realiza en una sola instancia de la app: cuenta A → elegir cerrar sesión → registrar B → Partidos sin equipo ofrece crear → crear equipo B → logout → Login A → Partidos abre detalle propio → MiEquipo A sin datos de B → buscar un equipo ajeno → detalle de ese equipo → MiEquipo vuelve al propio. Verifica que el perfil A no cambie. Pasó en `integration-final.txt`.

**Persistencia probada:** lectura del documento y consulta de equipos desde Firestore tras guardar/editar, y reabrir la pantalla. **No ejecutado:** recargar la pestaña completa y restaurar sesión en una ejecución interactiva; no se presenta como prueba realizada.

## Reglas originales y propuesta

| Caso | Esperado | Original exportado | Propuesta local |
|---|---|---|---|
| GET del propio perfil inexistente | 404, no permiso denegado | Fallida: 403 | Aprobada |
| Crear/leer perfil con mismo UID | Permitido | Aprobada | Aprobada |
| Promover propio rol a admin | Denegado | Fallida: permitido | Aprobada |
| Inicializar jugador una vez, impedir promoción posterior | Permitido y después denegado | Fallida: permite promoción | Aprobada |
| Completar nombre/teléfono sin cambiar identidad | Permitido | Aprobada | Aprobada |
| Leer perfil ajeno | Denegado | Aprobada | Aprobada |
| Propietario edita su equipo | Permitido | Fallida: denegado | Aprobada |
| Usuario normal crea partido oficial | Denegado | Fallida: permitido | Aprobada |
| Usuario normal borra galería | Denegado | Fallida: permitido | Aprobada |
| Escribir reserva sin exclusividad | Denegado | Aprobada | Aprobada |

Los seis fallos de reglas representan cinco problemas (dos casos cubren el rol). El fallo UI original es registro: Create Account crea Auth, pero `maybeCreateUser` no puede leer el perfil inexistente con esa regla. Con propuesta se comprueba el recorrido completo, incluida la actualización nativa `rol: jugador`. **No se desplegó la propuesta ni se comprobó que las reglas exportadas sean las actualmente desplegadas.**

Al cambiar cuentas se observaron mensajes de permiso denegado en consultas de usuarios/equipos anteriores. Los logs se conservan. Aunque los casos cubiertos no muestran datos de otra cuenta, queda pendiente revisar cancelación de consultas y manejo visible de errores (A17); no se interpreta todo error de consulta como lista vacía.

## Canvas y correcciones del montaje

Las imágenes en `audit/evidence/canvas` son **previews de FlutterFlow**, no capturas de Firebase ejecutándose. Las pruebas anteriores son widgets reales renderizados en Chrome con Auth/Firestore locales; no equivalen a una prueba manual de Android/iOS.

El montaje final usa MyApp, la ruta inicial de cada caso, referencias serializadas por ID y la ruta efectivamente mostrada. Los toques fallidos son fatales. Antes, arrancar siempre HomePage podía producir una redirección tardía al abrir MiEquipo sin perfil y una prueba engañosa; se corrigió y se repitió la suite. También se corrigieron expectativas / frente a /homePage y toques fuera de la parte visible de tarjetas. Se conservan esos fallos históricos; no se contabilizan como errores actuales del producto ni se borraron pruebas.

El SDK Windows necesita `audit/canvaskit_bridge.mjs` para servir sus recursos CanvasKit al navegador de pruebas. No modifica SDK, aplicación ni respuestas Firebase. La revisión automática rechazó lanzar un segundo Chrome para capturas con «blocked by policy»; se continuó con Chrome de pruebas y canvas diferenciados.

## Casos funcionales aún no ejecutados

**6 escenarios pendientes**, únicamente en emuladores o entorno/cuentas autorizados:

| # | Acción | Resultado esperado | Dependencia |
|---|---|---|---|
| 1 | Guardar equipo, recargar pestaña y restaurar sesión | Misma cuenta, referencia y datos; sin duplicación | Mantener emuladores activos; entrada demo sin reset de sesión |
| 2 | Atrás del dispositivo con cambios sin guardar | Confirmar descarte; cancelar conserva cambios | Configuración A19 y dispositivo/Android SDK |
| 3 | Dos usuarios reservan simultáneamente; pasado, reintentos y recarga | Una reserva exclusiva, confirmación solo tras escritura | Turnos reales, decisiones de negocio y reglas; A15 |
| 4 | Cortar Internet/denegar permisos y reintentar | Error visible, no falso vacío/éxito ni carga interminable | A17 |
| 5 | Cancelar/fallar subida a galería y luego reintentar | No documento vacío/duplicado; imagen real persistida | Storage, permisos, A21 |
| 6 | Próximo partido y agenda poblada, rival ausente/reserva opcional | Datos reales, sin inventar rivales ni resultados | Fuente real/modelo definido; A16/A22 |

También falta revisar en consola de producción email/password habilitado, reglas desplegadas e índice compuesto. No se ejecutaron comprobaciones de producción que creen datos. La entrada `audit/main_demo.dart` permite revisar manualmente con `--dart-define=AUDIT_PROPOSED_RULES=true` y conserva sesión en recargas; `AUDIT_RESET_SESSION=true` la reinicia explícitamente.

## Estado final

La app corregida compila para web y las funciones cubiertas con reglas propuestas pasan. La fuente visual está guardada en FlutterFlow main; el Git de auditoría y su PR siguen separados de main. **No está aprobada para producción:** permanecen las diferencias de reglas, reservas sin exclusividad implementada, escenarios no ejecutados y advertencias. El PR continúa en borrador y sin integrar.
