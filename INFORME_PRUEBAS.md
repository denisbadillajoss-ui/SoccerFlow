# Informe de pruebas — Soccer Flow

Entorno: Windows, Flutter 3.47.8/Dart 3.13.7, Chrome 158.0.8127.108. Firebase Emulator Suite CLI 15.39.0, proyecto aislado **demo-soccerflow-audit**. Nunca se crearon usuarios, reservas ni fixtures en producción. Archivos de evidencia en `audit/evidence`.

Consolidación sin contar reintentos: **122 casos automatizados: 113 aprobados y 9 fallidos**. Desglose: layout 92/92; flujos con reglas exportadas 6/7; test básico 1/1; reglas exportadas 4/9; reglas propuestas 9/9; interfaz con reglas propuestas 1/4. Además, **8 casos funcionales no ejecutados** de la lista de aceptación. Comandos de compilación/doctor/análisis se registran aparte; iOS no se ejecutó y APK quedó bloqueado por el entorno.

## Comandos y validación

| Prueba | Página/componente | Esperado | Obtenido | Estado | Evidencia/observaciones |
|---|---|---|---|---|---|
| flutter doctor -v | Entorno | Plataformas listas | Web disponible; Android SDK ausente, Windows C++ incompleto | Fallida | doctor.txt; limitación de entorno |
| flutter --version | SDK | Identificar versión | 3.47.8 / 3.13.7 | Aprobada | version.txt |
| flutter pub get | Dependencias | Resolver sin cambios masivos | 155 paquetes; 55 versiones más nuevas incompatibles no instaladas | Aprobada | test-initial.txt incluye resolución; pubspec.lock |
| flutter analyze --no-pub | Aplicación/tests | Sin errores/advertencias | 0 errores; 323 warnings y 204 info, salida 1 | Fallida | analyze-final.txt; inicial: 304 warnings y 178 info |
| flutter test original | Test básico | Montaje funciona | 1/1 pasa | Aprobada | test-initial.txt; no es prueba funcional |
| flutter devices | Entorno | Dispositivos disponibles | Chrome, Edge, Windows; runner FlutterFlow no reportó dispositivos | Aprobada | devices.txt |
| flutter build web --no-pub | Aplicación original corregida | Compilación | build/web generado | Aprobada | build-web-final.txt |
| build web entrada demo | Entorno aislado | Compilación demo | build/audit-web generado | Aprobada | build-demo-web.txt; no publicar como versión de producción |
| flutter build apk --debug --no-pub | Android | APK | No Android SDK found | Fallida | build-apk.txt; no llegó a compilar |
| Compilación iOS | iOS | Compilar | Windows no dispone de Xcode | No ejecutada | No hay entorno compatible |
| fft check/status/diff | Configuración nativa | Limpia y guardada | Sin cambios ni advertencias pendientes | Aprobada | native-final.txt; no equivale a prueba Firebase |

## Renderizado real de widgets en Chrome

Se ejecutaron **92 casos de layout** con el árbol real exportado dentro de MyApp y conexiones Firebase locales: **88 casos** (11 páginas × 8 tamaños), **3 formularios** con teclado simulado de 250 px y escala de texto 1.5, **1 MiEquipo sin equipo** con acceso a crear/cerrar sesión. Resultado: 92 aprobadas; `browser-verified.txt` contiene estos casos y los primeros flujos. No hubo excepciones de renderizado en esos casos. Los tests capturan `tester.takeException()`; no se aceptó una simple validación estática como prueba de overflow.

Tamaños en píxeles lógicos: **320×568, 360×640, 375×667, 390×844, 393×852, 412×915, 430×932, 768×1024**. Las rutas con parámetros usan IDs serializados correctamente. La ejecución anterior `browser-responsive.txt` pasó también 92, pero incluía referencias mal codificadas: no se usa como evidencia de contenido seleccionado; se repitió con referencias válidas.

| Casos | Página | Resultado esperado | Obtenido | Estado | Evidencia |
|---|---|---|---|---|---|
| 8 | Login | Layout sin excepción | Sin excepción | Aprobada | browser-verified.txt |
| 8 | Registro | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 8 | HomePage | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 8 | MiEquipo con equipo | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 8 | Equipos | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 8 | DetallesEquipos | Referencia válida y layout | Sin excepción | Aprobada | mismo |
| 8 | crearequipo | Modo edición y layout | Sin excepción | Aprobada | mismo |
| 8 | Canchas | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 8 | reservacancha | Referencia válida y layout | Sin excepción | Aprobada | mismo |
| 8 | Partidos | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 8 | Galeria | Layout sin excepción | Sin excepción | Aprobada | mismo |
| 3 | Login/Registro/crearequipo | Teclado/texto ampliado sin overflow | Sin excepción | Aprobada | mismo |
| 1 | MiEquipo vacío | Crear y cerrar sesión accesibles | Ambos accesibles | Aprobada | mismo |

Estas son pruebas de widgets ejecutadas en navegador, con renderizado calculado y datos locales. No equivalen a pruebas manuales completas en un teléfono ni a una inspección visual de cada estado. Las capturas [MiEquipo](audit/evidence/canvas/audit-miequipo.png), [Login](audit/evidence/canvas/soccer-login-audit.png), [Home pequeño](audit/evidence/canvas/home-navbar-320.png) y restantes en esa carpeta corresponden **al canvas de FlutterFlow**, no al test Firebase. Las capturas blancas de depuración fuera de canvas no son evidencia de pantallas correctas.

Las listas de Partidos y Galeria no tienen filas pobladas en los fixtures del navegador: allí se verificó el estado sin registros, no contenido de encuentros o imágenes reales.

## Flujos de interfaz

| Caso | Esperado | Obtenido / estado | Evidencia |
|---|---|---|---|
| Acceder, confirmar cierre y volver a ruta privada | Home, logout, Login al intentar privado | Aprobada | browser-functional.txt; se confirma diálogo y se comprueba ruta efectivamente mostrada |
| Registro con sesión: continuar | Mismo UID y perfil intacto | Aprobada | browser-flows-final.txt y flows-final-console.txt |
| Registro con sesión: otra cuenta | Cierre explícito, formulario limpio, estado privado vacío | Aprobada | mismo |
| Registro inválido | No crear cuenta ni navegar | Aprobada | mismo |
| Registro válido nuevo | Auth y perfil mismo UID, Home al guardar | **Fallida**: Auth crea cuenta local, GET del perfil denegado por reglas; permanece Registro | mismo; A10, error real conservado |
| MiEquipo largo, 320×568, escala 1.5; tres iconos NavBar | Nombre completo, editar/partidos/logout accesibles; rutas sin apilar | Aprobada | browser-flows-final.txt |
| Buscar equipo, abrir detalle seleccionado y regresar | Referencia correcta y retorno Equipos | Aprobada | browser-search-final.txt; texto exacto, otro equipo excluido y toque en zona visible |

Se conservan logs anteriores fallidos para distinguir problemas de montaje de fallos reales. El primer test de acceso/continuación exigía ruta / en vez de /homePage; se corrigió la expectativa. El bloqueo de perfil no se ocultó ni se retiró el caso.

La ruta visible se consulta con `MyApp.getRoute`, igual que la aplicación. `routeInformationProvider` puede conservar la URI solicitada antes de una redirección o navegación imperativa y no es una comprobación válida de la pantalla mostrada. Los fallos anteriores por esa aserción son del montaje de prueba y quedan documentados.

## Pruebas adicionales con propuesta de reglas (no producción)

Se ejecutó también la interfaz contra Auth 9098/Firestore 8081, mediante `--dart-define=AUDIT_PROPOSED_RULES=true`. No se cambió la configuración de producción ni se desplegó la propuesta.

| Caso | Resultado observado | Estado |
|---|---|---|
| Cuenta nueva y perfil | Auth crea cuenta, pero actualización de perfil recibe permission-denied en la regla update; queda Registro | Fallida; investigar identidad/token/campos de solicitud; el test REST positivo no demuestra este recorrido |
| Crear/editar equipo y recargar | Se crea/asocia documento estable y llega a MiEquipo, pero el test no encuentra el nuevo nombre/botón; no alcanza a probar edición completa | Fallida; revisar actualización y sesión en ejecución |
| Recuperar perfil faltante | Ya no ocurre la lectura nula corregida en A25; falla la aserción de UID de la cuenta recuperada | Fallida; revisar sincronización de sesión antes de aprobar |
| Búsqueda/detalle con texto largo | Se excluye otro equipo; detalle recibe referencia correcta y regresa a Equipos | Aprobada en browser-proposed-search-final.txt |

Evidencia: `browser-proposed-final.txt`, `proposed-final-console.txt`. **La propuesta no está lista para desplegarse solo porque pasan sus nueve tests directos.** Estos fallos adicionales quedan abiertos dentro de A17 y los bloqueos de registro/actualización; no se simula éxito ni se elimina la prueba.

## Seguridad Firestore en emuladores

| Caso | Esperado | Reglas exportadas | Propuesta local |
|---|---|---|---|
| GET del propio perfil inexistente | 404, no denegado | **Fallida: 403** | Aprobada |
| Crear/leer perfil del mismo UID | Permitido | Aprobada | Aprobada |
| Promover propio rol a admin | Denegado | **Fallida: permitido** | Aprobada |
| Completar nombre/teléfono sin cambiar identidad | Permitido | Aprobada | Aprobada |
| Leer perfil privado ajeno | Denegado | Aprobada | Aprobada |
| Propietario edita su equipo | Permitido | **Fallida: denegado** | Aprobada |
| Usuario normal crea partido | Denegado | **Fallida: permitido** | Aprobada |
| Usuario normal borra galería | Denegado | **Fallida: permitido** | Aprobada |
| Reservar mientras no hay exclusividad | Denegado | Aprobada | Aprobada |

Exportadas: **4 aprobadas, 5 fallidas** (`firestore-rules.txt`). Propuesta aislada: **9 aprobadas, 0 fallidas** (`firestore-rules-proposed.txt`). Son dos configuraciones distintas; no se suman como si producción estuviera corregida. La propuesta no fue desplegada y no cubre aún todas las invariantes de negocio. Las pruebas directas de reglas no sustituyen los recorridos UI: el primer recorrido con propuesta falló, como registra `browser-proposed.txt`; su resultado final queda separado.

## Aceptación pendiente: lista ordenada

**11 escenarios pendientes: 3 ya tienen una prueba automatizada fallida con propuesta, 8 no se ejecutaron como recorridos completos.** Probar únicamente en emuladores o entorno/cuentas autorizados, después de resolver sus dependencias.

| # | Acción | Resultado esperado | Bloqueo / estado |
|---|---|---|---|
| 1 | Crear cuenta nueva tras aprobar A10 | users/{UID}, nombre/teléfono; Home solo al confirmar | Fallida con propuesta; requiere resolver actualización del perfil |
| 2 | Entrar con Auth sin perfil y elegir continuar/recuperar | Recupera mismo UID sin Create Account | Fallida con propuesta; requiere revisar sincronización de sesión |
| 3 | Registrar correo duplicado | Error real, sin sobrescribir perfil | No ejecutada en UI |
| 4 | Credenciales incorrectas y cambiar de cuenta | Error comprensible; sin datos de sesión anterior | No ejecutada en UI completa |
| 5 | MiEquipo vacío → crear → guardar → recargar | Un equipo ID estable y users.equipoRef persistido | Fallida con propuesta al verificar interfaz actualizada; documento/asociación sí se escribieron |
| 6 | Editar equipo → guardar → recargar → atrás | Mismo documento, sin duplicar ni volver a formulario | No ejecutada; A12 |
| 7 | Abrir detalle sin referencia y con equipo eliminado | Explicación y retorno seguro | No ejecutada como flujo manual |
| 8 | Botón atrás del dispositivo con formulario modificado | Confirmar descartar; cancelar conserva cambios | No ejecutada; A19 y sin Android SDK |
| 9 | Reservar turno y recargar; dos usuarios simultáneos y pasado | Una sola reserva confirmada, sin pasado; persistencia | No ejecutada; A15 |
| 10 | Cortar Internet/denegar permisos en consultas, imágenes y subida | Error/reintento; sin spinner indefinido ni documentos vacíos | No ejecutada; A17/A21 |
| 11 | Ver próximo partido propio; partido sin rival/reserva opcional | Datos reales, no generar rivales ni resultados | No ejecutada con fixture completo; A16/A22 |

También pendiente confirmar en consola de producción proveedor email/password, reglas desplegadas e índice compuesto. No se presentan como comprobados. La API real se inspeccionó mediante GET tipado Open-Meteo; faltan pruebas UI de respuesta vacía y desconexión deliberadas.

## Estado

La app **compila para web**, conserva el diseño y tiene mejoras nativas guardadas. Firebase funciona para las operaciones permitidas en los emuladores; la configuración exportada falla en operaciones esenciales y en controles de seguridad. No está aprobada para producción ni para integrar automáticamente el PR. Los resultados finales por caso prevalecen sobre los reintentos anteriores; el chat de entrega indica el total consolidado.
