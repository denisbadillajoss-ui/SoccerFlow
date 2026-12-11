import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    'pl2jsqig': {
      'es': 'Soccer Flow',
      'en': 'Soccer Flow',
    },
    '6nhz3uq8': {
      'es': 'Soccer',
      'en': 'Soccer',
    },
    'fzfb4g7n': {
      'es': 'FLOW',
      'en': 'FLOW',
    },
    'w524cdzp': {
      'es': 'Menu Principal',
      'en': 'Main Menu',
    },
    '704necgl': {
      'es': '¿Qué querés hacer hoy?',
      'en': 'What do you want to do today?',
    },
    'w5thd3l5': {
      'es': 'Reserva de cancha',
      'en': 'Court reservation',
    },
    'xa7v6vz1': {
      'es': 'Ver Equipos',
      'en': 'View Teams',
    },
    'lihpf3u3': {
      'es': 'Agenda de partidos',
      'en': 'Match schedule',
    },
    'busxzdiy': {
      'es': ' ',
      'en': '',
    },
    '1y93ev57': {
      'es': 'Partidos',
      'en': 'Matches',
    },
    'f0uh595m': {
      'es': 'Mi Equipo',
      'en': 'My Team',
    },
    '0lesgrwk': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Login
  {
    '6h9y2dhn': {
      'es': 'Soccer Flow',
      'en': 'Soccer Flow',
    },
    '7jf24vl2': {
      'es': 'Soccer',
      'en': 'Soccer',
    },
    'njf371nq': {
      'es': 'FLOW',
      'en': 'FLOW',
    },
    'p48ixhn1': {
      'es': 'Correo electrónico',
      'en': 'Email',
    },
    'v08oyajh': {
      'es': 'Ingrese su correo electronico',
      'en': 'Enter your email address',
    },
    'b29vv7d5': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'f0jm0uz8': {
      'es': 'Ingrese su Contraseña',
      'en': 'Enter your password',
    },
    'xpczt6a5': {
      'es': 'Entrar',
      'en': 'Enter',
    },
    'y97cxhtx': {
      'es': 'Registrarme',
      'en': 'Register',
    },
    '9jmbtkdm': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Registro
  {
    'y4af4qgp': {
      'es': 'Soccer Flow',
      'en': 'Soccer Flow',
    },
    'ndwwqp40': {
      'es': 'Soccer',
      'en': 'Soccer',
    },
    'lp730es6': {
      'es': 'FLOW',
      'en': 'FLOW',
    },
    'sj3ahv0z': {
      'es': 'Ya hay una sesión activa',
      'en': 'There is already an active session.',
    },
    'sttvcn7q': {
      'es':
          'Para registrar a otra persona, primero elegí cerrar esta sesión. No se modificarán los datos de la cuenta actual.',
      'en':
          'To register another person, first choose to log out of this session. The current account details will not be modified.',
    },
    'vlnngjho': {
      'es': 'Cerrar sesión y registrar otra cuenta',
      'en': 'Log out and register another account',
    },
    'oqungo5r': {
      'es': 'Continuar con mi cuenta',
      'en': 'Continue with my account',
    },
    '79zewt5h': {
      'es': 'Nombre',
      'en': 'Name',
    },
    'abq4di39': {
      'es': 'Ingrese su nombre',
      'en': 'Enter your name',
    },
    'vxn53fls': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'ok1wgymw': {
      'es': 'Ingrese su numero',
      'en': 'Enter your number',
    },
    'z6ihwdzk': {
      'es': 'Correo electrónico',
      'en': 'Email',
    },
    'og8f3ytc': {
      'es': 'Ingrese su correo electronico',
      'en': 'Enter your email address',
    },
    '97y76eqh': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'qwqzvsmv': {
      'es': 'Ingrese una contraseña',
      'en': 'Enter a password',
    },
    'mjdcz5nm': {
      'es': 'Recuperar perfil',
      'en': 'Recover profile',
    },
    'zo3l55ty': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    'rnp17f0r': {
      'es': 'Ingresá un correo válido',
      'en': 'Enter a valid email address',
    },
    't66yguoj': {
      'es': 'Usá al menos 6 caracteres',
      'en': 'Use at least 6 characters',
    },
    '9fy4n48r': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    'l2jfozcg': {
      'es': 'Ingresá tu nombre',
      'en': 'Enter your name',
    },
    'niri9udn': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    '3rtk6j5x': {
      'es': 'Ingresá tu teléfono',
      'en': 'Enter your phone number',
    },
    'tcyk30k6': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Canchas
  {
    '2dmja5be': {
      'es': 'Canchas y reservas',
      'en': 'Courts and reservations',
    },
    'k8f4rsbp': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // reservacancha
  {
    'f4lmm0m1': {
      'es': 'Reserva de cancha',
      'en': 'Court reservation',
    },
    'miulnu8x': {
      'es': 'Elegí la fecha con el calendario',
      'en': 'Choose the date with the calendar',
    },
    'l05f80o1': {
      'es': 'Search...',
      'en': 'Search...',
    },
    '9ad477mb': {
      'es': 'Fecha',
      'en': 'Date',
    },
    'sgtq7uan': {
      'es': 'No se puede confirmar una reserva',
      'en': 'A reservation cannot be confirmed',
    },
    'mwfwmjpe': {
      'es':
          'Esta cancha no tiene horarios de reserva habilitados. No se realizó ninguna reserva ni cobro. Volvé a Canchas para continuar.',
      'en':
          'This court does not have available reservation times. No reservation or payment was made. Return to Courts to continue.',
    },
    'gz1lqxi5': {
      'es': 'Volver a Canchas',
      'en': 'Back to Courts',
    },
    'j8l0zmdr': {
      'es': 'Copiar código',
      'en': 'Copy code',
    },
    '8996vb2w': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // crearequipo
  {
    '666qpdb2': {
      'es': 'Soccer Flow',
      'en': 'Soccer Flow',
    },
    'as3gv1b1': {
      'es': 'Equipo',
      'en': 'Equipment',
    },
    'y8i5zfk7': {
      'es': 'Nombre del equipo',
      'en': 'Team name',
    },
    'aeezfmhw': {
      'es': 'Los toros negros',
      'en': 'The black bulls',
    },
    'wwqgp1ji': {
      'es': 'Ciudad / sede',
      'en': 'City / Headquarters',
    },
    'ni7ko518': {
      'es': 'Cartago',
      'en': 'Carthage',
    },
    '8mg1ttqd': {
      'es': 'Capitan del equipo',
      'en': 'Team Captain',
    },
    'gxhafhgd': {
      'es': 'Ramirez',
      'en': 'Ramirez',
    },
    'mj35ljmo': {
      'es': 'Portero del equipo',
      'en': 'Goalkeeper of the team',
    },
    'zzrb9j0y': {
      'es': 'Colador Fernandez',
      'en': 'Fernandez Colander',
    },
    'lmlssh6z': {
      'es': 'Cantidad de miembros actuales',
      'en': 'Number of current members',
    },
    '12xbf869': {
      'es': '9',
      'en': '9',
    },
    '015fzco0': {
      'es': 'Reintentar carga',
      'en': 'Retry loading',
    },
    'o0xpp1od': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    'kcobn5v5': {
      'es': 'Ingresá un dato válido',
      'en': 'Enter valid information',
    },
    'hhgefe90': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    'xujqjczc': {
      'es': 'Ingresá un dato válido',
      'en': 'Enter valid information',
    },
    'm1vqz2yv': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    'p0gquu0v': {
      'es': 'Ingresá un dato válido',
      'en': 'Enter valid information',
    },
    'ht3q2okn': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    '4ohlvlqj': {
      'es': 'Ingresá un dato válido',
      'en': 'Enter valid information',
    },
    'gtrqk6nm': {
      'es': 'Completá este campo',
      'en': 'Complete this field',
    },
    '1cusu7g4': {
      'es': 'Ingresá un entero mayor que cero',
      'en': 'Enter an integer greater than zero',
    },
    '1by2m6nn': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Equipos
  {
    '8ahuh5bs': {
      'es': 'Equipos',
      'en': 'Teams',
    },
    'azi9mugk': {
      'es': 'Buscar equipo',
      'en': 'Looking for a team',
    },
    'c7cgf783': {
      'es': 'Nombre exacto del equipo',
      'en': 'Exact name of the team',
    },
    'j7o088wv': {
      'es':
          'Buscá por el nombre completo. Borrá el texto para ver todos los equipos.',
      'en': 'Search by full name. Delete the text to see all teams.',
    },
    'oivttwxs': {
      'es':
          'Si la lista no carga, revisá tu conexión o permisos y tocá la lupa para reintentar.',
      'en':
          'If the list doesn\'t load, check your connection or permissions and tap the magnifying glass to try again.',
    },
    'wzuklyvn': {
      'es': 'Mi Equipo',
      'en': 'My Team',
    },
    'efawuk8w': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // DetallesEquipos
  {
    'ffw09wd0': {
      'es': 'Detalles del equipo',
      'en': 'Equipment details',
    },
    'a8cnjvul': {
      'es': 'Partidos',
      'en': 'Matches',
    },
    'a5hsea6g': {
      'es': 'Consultar la agenda del equipo',
      'en': 'Schedule not available',
    },
    'movf80xe': {
      'es': 'Tocá la agenda para ver los partidos de este equipo.',
      'en':
          'This team\'s schedule is not enabled. You can continue viewing their information or return to Teams.',
    },
    'fky1alwz': {
      'es': 'Solicitar unirse',
      'en': 'Request to join',
    },
    '7824n057': {
      'es': 'Volver a Equipos',
      'en': 'Back to Teams',
    },
    'qwks78lh': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // MiEquipo
  {
    'jlqismyw': {
      'es': 'Mi Equipo',
      'en': 'My Team',
    },
    '1papbbqa': {
      'es': 'SOCCER',
      'en': 'SOCCER',
    },
    'a1c7g8c9': {
      'es': 'FLOW',
      'en': 'FLOW',
    },
    'rpyz1xh1': {
      'es': 'Integrantes',
      'en': 'Members',
    },
    't0d01d8v': {
      'es': 'Ver partidos',
      'en': 'Watch matches',
    },
    '6r6gepqf': {
      'es': 'Editar equipo',
      'en': 'Edit team',
    },
    'gkavorea': {
      'es': 'Solo la persona que creó el equipo puede editarlo.',
      'en': 'Only the person who created the team can edit it.',
    },
    'cl5crvdo': {
      'es': 'Crear Equipo',
      'en': 'Create Team',
    },
    'bcrd1ks7': {
      'es': 'Completar perfil',
      'en': 'Complete profile',
    },
    'mxrjg10k': {
      'es': 'Cerrar sesión',
      'en': 'Log out',
    },
    'f87s0zm9': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Partidos
  {
    'ho9oh0fc': {
      'es': 'Partidos',
      'en': 'Matches',
    },
    'wpz7tgmt': {
      'es':
          'Si la lista no carga, revisá tu conexión o permisos y tocá actualizar para reintentar.',
      'en':
          'If the list doesn\'t load, check your connection or permissions and tap the magnifying glass to try again.',
    },
    'i6489fy7': {
      'es': 'Equipo local',
      'en': '',
    },
    'rdwtnbr5': {
      'es': 'Ver galería',
      'en': 'View gallery',
    },
    't21g9rkp': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Galeria
  {
    'nyvj9bbd': {
      'es': 'Galería',
      'en': 'Gallery',
    },
    'vk15w1jn': {
      'es':
          'Si la lista no carga, revisá tu conexión o permisos y tocá actualizar para reintentar.',
      'en':
          'If the list doesn\'t load, check your connection or permissions and tap the magnifying glass to try again.',
    },
    '2exxvpq7': {
      'es': 'Subir foto',
      'en': 'Upload photo',
    },
    'obl5ianf': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Miscellaneous
  {
    'mjxj8la6': {
      'es': '',
      'en': '',
    },
    'hacyv0uc': {
      'es': '',
      'en': '',
    },
    '0lc6xho6': {
      'es': '',
      'en': '',
    },
    '3xqd66eh': {
      'es': '',
      'en': '',
    },
    '4unjnu4q': {
      'es': '',
      'en': '',
    },
    '2214r0hu': {
      'es': '',
      'en': '',
    },
    'f8bygcs2': {
      'es': '',
      'en': '',
    },
    'xs0c8uya': {
      'es': '',
      'en': '',
    },
    '0x4qaowk': {
      'es': '',
      'en': '',
    },
    'qqxhsuib': {
      'es': '',
      'en': '',
    },
    'qtiqoc6t': {
      'es': '',
      'en': '',
    },
    'p8xm85l5': {
      'es': '',
      'en': '',
    },
    'b7uo2vk6': {
      'es': '',
      'en': '',
    },
    'v1p2yeps': {
      'es': '',
      'en': '',
    },
    '21t6y0a8': {
      'es': '',
      'en': '',
    },
    'dow62e0g': {
      'es': '',
      'en': '',
    },
    'qjznpxov': {
      'es': '',
      'en': '',
    },
    'apuo68d7': {
      'es': '',
      'en': '',
    },
    'l5aaaalk': {
      'es': '',
      'en': '',
    },
    'v4zc06yd': {
      'es': '',
      'en': '',
    },
    'w8mm4bnb': {
      'es': '',
      'en': '',
    },
    'z8bjbka4': {
      'es': '',
      'en': '',
    },
    '9h85mhp5': {
      'es': '',
      'en': '',
    },
    '94yrzn4k': {
      'es': '',
      'en': '',
    },
    'c6rfpaz5': {
      'es': '',
      'en': '',
    },
    'wbgt1t2f': {
      'es': '',
      'en': '',
    },
    'b0x217qq': {
      'es': '',
      'en': '',
    },
    'daqofplj': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
