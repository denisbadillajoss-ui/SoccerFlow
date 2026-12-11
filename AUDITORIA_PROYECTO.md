# Auditoría de Soccer Flow — 9 y 10 de diciembre de 2026

## Estado y alcance

Inspeccionados **11 páginas, 1 componente, 6 colecciones**, API, rutas, acciones, recursos, reglas e índice exportados. El estado recibido también contiene Partidos y Galeria; se conservaron igual que las nueve páginas solicitadas. No se eliminaron datos ni funcionalidades. No se desplegó Firebase ni se modificaron reglas de producción.

Original preservado en `main`; correcciones y documentación Git en `fix/soccerflow-audit`. FlutterFlow continúa en `main` por decisión del usuario. La compilación web pasa, pero hay bloqueos críticos: el PR debe quedar sin integrar. Las reglas probadas son las exportadas; **no se verificó que coincidan con las actualmente desplegadas**.

## Hallazgos

**30 hallazgos: 17 corregidos en configuración nativa, 13 pendientes.** Una propuesta local de reglas no se cuenta como corrección aplicada a producción. Los diagnósticos del analizador se informan por separado.

| ID | Gravedad | Problema | Resultado y archivos afectados |
|---|---|---|---|
| A01 | Media | Dos botones Login de 40% más padding/gap excedían ancho pequeño | Corregido: Expanded, mismo diseño. `pages/login.dart` → exportación `lib/pages/login` |
| A02 | Alta | Auth no enlazaba explícitamente errores antes del paso siguiente | Corregido: salidas nativas de error y retorno tras fallo Signup. `pages/login.dart`, `registro.dart` |
| A03 | Media | Código de reserva persistido entre sesiones | Corregido: limpieza en acceso, cierre y entrada de reserva. Login, Registro, MiEquipo, reservacancha |
| A04 | Alta | QR derivado de cancha simulaba código de reserva | Corregido: QR/copiar solo con código confirmado disponible. reservacancha |
| A05 | Media | Clima con JSON sin tipo y valor sin resolver | Corregido: temperatura escalar tipada, vacío/error y reintento. api.dart, schema.dart, HomePage |
| A06 | Media | Agenda sin contexto del equipo seleccionado | Corregido: equipoRef opcional y filtro local/visita; enlace desde DetallesEquipos. Partidos, rutas |
| A07 | Media | 0-0 para partido no terminado | Corregido: marcador solo finalizado; antes estado real. Partidos |
| A08 | Media | Textos internos literales y nombre truncado en detalles | Corregido: mensajes, nombre sin maxLines y enlace a agenda. DetallesEquipos |
| A09 | Media | Galeria perdía origen y reintento mencionaba control inexistente | Corregido: safePop y actualizar consulta; retirado estado sin uso. Galeria |
| A10 | Crítica | GET propio inexistente requiere resource.data.uid y falla | Pendiente: reglas users; reproducido en emulador. Propuesta pasa prueba |
| A11 | Crítica | Usuario puede promover su rol a admin | Pendiente: reglas users; propuesta limita campos |
| A12 | Alta | Propietario no puede editar equipo por write:false | Pendiente: reglas equipos; propuesta permite update limitado |
| A13 | Crítica | Todo autenticado puede crear/actualizar partidos | Pendiente: reglas partidos; propuesta requiere admin |
| A14 | Alta | Todo autenticado puede modificar/borrar galeria | Pendiente: reglas galeria; propuesta requiere admin |
| A15 | Alta | Sin turnos ni flujo válido de escritura de reservas | Bloqueado por decisiones y exclusividad; confirmar sigue deshabilitado |
| A16 | Media | Sin integrantes reales ni asociación opcional partido-reserva | Pendiente de modelo; cantidadMiembros no representa jugadores individuales |
| A17 | Alta | Algunas consultas/escrituras no tienen rama explícita de error | Pendiente: fallos pueden dejar estado de carga; al cambiar cuentas se observaron consultas anteriores con permiso denegado. Revisar cancelación y error visible; no equivale a lista vacía |
| A18 | Alta | ID equipo=UID evita otro ID pero set no garantiza exclusividad concurrente | Pendiente: reglas create/update y concurrencia; no se afirma protección completa |
| A19 | Media | Descarte se confirma con botón visible, no con atrás del dispositivo | Pendiente de configuración nativa y prueba en dispositivo |
| A20 | Media | Advertencias/obsolescencias/código generado sin usar | Pendiente; no se reescribió masivamente el generador |
| A21 | Media | Cancelación/fallo al subir galería requiere verificación | Pendiente: comprobar ruta Storage y no crear registro vacío. Reglas solo permiten escribir en users/{uid} |
| A22 | Media | Falta próximo partido en Home y hay consultas de colección completa | Pendiente: consultas por referencia/fecha e índices; sin datos inventados |
| A23 | Media | Inicio exportado usa /homePage, pero NavBarSoccer comparaba solo / | Corregido: reconocer ambas rutas para sección activa y evitar navegar al mismo inicio. Componente nativo y exportación |
| A24 | Alta | Lote de guardar equipo hacía commit después de asociar/navegar; edición también podía navegar antes de confirmar | Corregido: escritura nativa esperada, luego asociación/lectura y navegación. Se quitó el envoltorio BatchFirestoreWrites, sin cambiar ID ni documento editado. crearequipo |
| A25 | Alta | Recuperación intentaba precargar nombre/teléfono desde perfilSesion nulo | Corregido: precargar solo si existe documento; si falta, conservar campos vacíos y flujo de recuperación de la misma cuenta. Registro |
| A26 | Alta | MiEquipo retenía datos anteriores al guardar: volver a la misma ruta conserva su estado y no repite onLoad | Corregido: consultas nativas en vivo del perfil/equipos con On Data Change que vuelve a consultar datos; creación y edición verificadas al regresar |
| A27 | Alta | Recuperación precargaba correo desde currentUserEmail, que puede conservar un perfil anterior, y dejaba ese campo bloqueado | Corregido: leer correo solo del perfil consultado por UID; si falta, solicitar correo/contraseña explícitamente y verificar el mismo UID antes de guardar. Nunca repetir Create Account |
| A28 | Alta | MiEquipo leía documento inexistente con getDocumentOnce, que falla al convertir snapshot nulo | Corregido: consulta por UID, lista de estado no persistida filtrada por referencia exacta users/{UID}, estado de perfil faltante y acción de recuperación; limpieza al salir |
| A29 | Media | Validar perfil en HomePage esperaba primero la API del clima | Corregido: consultar/validar perfil antes; si falta, ir a Registro y terminar esa cadena; clima después del perfil válido |
| A30 | Media | Partidos de Home abría la agenda general sin contexto del equipo propio | Corregido: reutilizar abrirMiEquipo(paraPartidos: true), abrir DetallesEquipos con su referencia u ofrecer crear si no tiene equipo |

## Registro: causa y corrección

El texto exacto «Usá el correo de la sesión actual para completar tu perfil.» **ya no estaba en el estado recibido ni en la exportación original de esta auditoría**. No se atribuye a una condición histórica que no se pudo observar. El flujo recibido ya separaba cuenta nueva y sesión activa, y se conservó.

La causa adicional reproducible actual es A10: la autenticación nativa ejecuta `maybeCreateUser`, primero lee `users/{UID}` y después crea si falta. La regla exportada comprueba `resource.data.uid`; en documento inexistente deniega la lectura. Auth puede crear cuenta y quedar sin perfil. Eliminar mensajes no resuelve esta condición.

Configurado/guardado: sin sesión valida nombre/teléfono/correo/contraseña, Create Account captura error y detiene cadena. UID de la cuenta se utiliza para completar su perfil. Sesión activa ofrece continuar o cerrar sesión explícitamente para registrar otra; limpia formulario y estado privado. Perfil faltante reutiliza autenticación de la misma cuenta para recuperación, sin repetir Create Account. Campos existentes no se reemplazan por los del registro de otra persona. Se relee UID/nombre/teléfono antes de Home; fallo no navega como éxito. No se guarda contraseña en Firestore.

Recuperar sigue bloqueado con las reglas exportadas hasta aprobar A10. Propuesta: GET propio autorizado por ruta, incluso inexistente. Email está declarado en FlutterFlow y probado en Auth Emulator; no se verificó su habilitación en consola de producción. No se crearon cuentas de prueba de producción.

La continuación encontró además que la acción nativa Create Account conservaba una actualización adicional `rol: jugador`, visible en el código exportado aunque no en la proyección textual de esa acción. La propuesta inicial la rechazaba. Se ajustó **solo la propuesta local** para permitir inicializar jugador una vez si no existía rol; permanece prohibida la promoción a admin. Sus diez pruebas directas pasan. Las reglas originales de FlutterFlow/Firebase no fueron modificadas.

Con esa propuesta, pasaron registro nuevo (Auth/perfil con mismo UID), recuperación sin repetir Create Account y creación/edición del mismo equipo. La recuperación ya no usa correo de un documento global posiblemente anterior. Si se ingresan credenciales de otra cuenta, el guardado se detiene por diferencia de UID y no sobrescribe su perfil. MiEquipo también maneja un perfil ausente sin convertir un snapshot inexistente.

## MiEquipo y distribución

MiEquipo ya usaba `Expanded(ListView(...))`, NavBarSoccer como hermano inferior y SafeArea en el estado recibido. Se conservó al conectar las consultas en vivo. Nombre puede crecer y controles se desplazan. No se atribuye aquí una corrección nueva de overflow de MiEquipo que ya estaba implementada; **1 estructura de overflow corregida en esta auditoría: Login**.

Previews en `audit/evidence/canvas` son canvas, sin resolver consultas/sesión y pueden ocultar contenido condicional. Las pruebas de navegador ejecutan widgets reales y calculan layout con Firebase local; están diferenciadas en el informe. Se conservaron paleta, fuentes, logo, iconos, textos salvo errores y distribución general. Sin páginas/componentes nuevos.

## Esquema real exportado

| Colección | Campos |
|---|---|
| users | email, display_name, phone_number, uid, rol:String; photo_url:ImagePath; created_time:DateTime; equipoRef:Ref(equipos) |
| equipos | nombre, ciudad, capitan, portero, ownerId:String; cantidadMiembros:int; created_time:DateTime |
| canchas | nombre, ubicacion, descripcion:String; precio:double; activa:bool |
| reservas | canchaId, canchaNombre, userId, horaInicio, horaFin, estado:String; fecha, created_time:DateTime |
| partidos | fecha:DateTime; hora, estado:String; golesLocal, golesVisita:int; canchaRef:Ref(canchas); equipoLocalRef, equipoVisitaRef:Ref(equipos); created_time:DateTime |
| galeria | titulo, descripcion:String; imagen:ImagePath; created_time:DateTime |

`users.equipoRef` sigue vigente. Reservas conserva IDs string. No se renombraron/migraron campos. No hay turnos, integrantes ni reservaRef en partidos.

## Desbloquear reservas

Propuesta mínima **no aplicada ni poblada**: colección turnos con `canchaRef:Ref(canchas)`, `inicio/fin:DateTime`, `habilitado:bool`, `precio:double`, `moneda:String`; un intervalo único con ID estable por cancha/inicio. A reservas agregar `turnoRef`, `canchaRef`, `userRef`, inicio/fin y precio/moneda, conservando campos originales. No comparar disponibilidad con cadenas de hora.

Reserva con ID igual a turno.id, reglas que solo permitan create de turno futuro habilitado y datos coincidentes/usuario propietario. Segundo set sobre mismo ID es update y debe rechazarse. Si también se modifica el turno, usar lote nativo y validar ambas partes con getAfter. **Diseño pendiente de implementar y probar simultáneamente**; consulta más escritura no garantiza exclusividad.

Decisiones del propietario: duración fija/variable y solapamientos; horario por cancha/día, feriados, zona horaria y anticipación; precios/moneda/pago; quién publica turnos; cancelación/vencimiento/reutilización; reserva personal o del equipo.

Intervención concreta, tras aprobar:

1. FlutterFlow → Firestore/Database: turnos, campos y referencias. Administración autorizada carga horarios reales.
2. reservacancha → acciones nativas: seleccionar turno futuro, crear con ID determinista y manejo de escritura/error; Batch Firestore Writes si se actualizan dos documentos. Habilitar confirmar recién entonces.
3. Firebase Console → Firestore Database → Rules: revisar y desplegar reglas completas con autorización explícita; reflejarlas también en FlutterFlow para conservar sincronización.
4. Firebase Console → Firestore Database → Indexes: revisar índice exportado `reservas(userId ASC, estado ASC, fecha ASC)`. Archivo existe; estado desplegado y error de despliegue no verificados.
5. Emuladores: dos usuarios concurrentes, reintentos y pasado; después aceptación en entorno autorizado.

Referencias: [acciones Firestore nativas](https://docs.flutterflow.io/integrations/database/cloud-firestore/firestore-actions/), [atomicidad Firestore](https://firebase.google.com/docs/firestore/manage-data/transactions).

## Partidos

Colección y página existentes consultan partidos reales y filtran por equipo local/visita cuando reciben equipoRef. Detalles abre la agenda del seleccionado. Falta definir quién programa partidos y autorizarlo en reglas. Para asociar con reserva, agregar `reservaRef` opcional y reutilizar cancha/intervalo confirmado. Rival sigue opcional; una reserva no crea partido automáticamente. Definir dos consultas por equipo o referencias participantes array-contains y sus índices. No se inventaron partidos ni jugadores.

## Navegación configurada

| Pantalla | Acciones | Retorno |
|---|---|---|
| Login | Auth, Registro, error real | Acceso reemplaza historial |
| Registro | Crear/completar/recuperar perfil; elegir cuenta | Login, con aviso de cierre si hay sesión |
| HomePage | Canchas, Equipos, MiEquipo, Partidos → detalle propio u ofrecer crear; clima/reintento | Raíz privada / NavBarSoccer |
| Equipos | Búsqueda exacta, detalle seleccionado, MiEquipo | HomePage / NavBarSoccer |
| DetallesEquipos | Equipo seleccionado, agenda filtrada; unir explica falta de modelo de aprobación | safePop / raíz segura |
| MiEquipo | Crear, editar propietario, partidos, reintentar, idioma, cerrar sesión | HomePage / NavBarSoccer |
| crearequipo | Crear ID=UID/asociar; reutilizar existente; editar misma referencia | MiEquipo; botón visible confirma descarte; guardar limpia historial |
| Canchas | Canchas activas, próxima reserva, selección, actualizar | HomePage |
| reservacancha | Cancha/fecha, estado sin turnos; no éxito simulado | Canchas |
| Partidos | Consulta, filtro, detalles local/visita, actualizar, finalizar admin en UI | safePop / raíz segura |
| Galeria | Consulta, actualizar, controles admin existentes | safePop / raíz segura |

NavBarSoccer existente: casa→HomePage, persona→MiEquipo, balón→Equipos, sección activa y sin apilar. No en Login/Registro. Controles mínimos incorporados/modificados: actualizar en Partidos/Galeria, vínculos local/visita y agenda, reintento de clima; flex en Login. Los demás retornos ya existían.

## Sincronización y límites

Cambios de producto hechos en configuración nativa y guardados con `fft push`; no Dart manual en lib. Exportación oficial posterior contiene páginas corregidas, API/structs y rutas. Revisión final fft check/status/diff y ausencia de pushes pendientes registrada al entregar. Snapshot en audit/flutterflow-native; diff completo en PR. Tests, docs, propuesta de reglas y entrada demo son solo repositorio. Firebase original no modificado/desplegado.

`analysis_options.yaml` excluye únicamente el snapshot `audit/flutterflow-native/**` porque contiene DSL que fft interpreta, no Dart compilable. Se conservan analizados todos los archivos de aplicación, tests y entrada demo. No se suprimieron reglas de análisis para ocultar errores. Las primeras ejecuciones de tests tuvieron errores del montaje (falta de MyApp, referencias codificadas incorrectamente, aserción / frente a /homePage y confirmación de cierre omitida); se corrigió el montaje, conservando los registros fallidos.

La revisión automática rechazó una segunda instancia Chrome para capturas con «blocked by policy», sin motivo más específico. Se continuó con Chrome de pruebas. Android SDK ausente; iOS no disponible en Windows. No se declara ejecución de recorridos que solo se inspeccionaron.
