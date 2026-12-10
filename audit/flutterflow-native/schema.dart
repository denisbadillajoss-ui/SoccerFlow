@Struct()
class ClimaNaranjo {
  double latitude;
  double longitude;
  double generationtime_ms;
  int utc_offset_seconds;
  String timezone;
  String timezone_abbreviation;
  double elevation;
  ClimaNaranjoCurrentWeatherUnits current_weather_units;
  ClimaNaranjoCurrentWeather current_weather;
}

@Struct()
class ClimaNaranjoCurrentWeatherUnits {
  String time;
  String interval;
  String temperature;
  String windspeed;
  String winddirection;
  String is_day;
  String weathercode;
}

@Struct()
class ClimaNaranjoCurrentWeather {
  String time;
  int interval;
  double temperature;
  double windspeed;
  int winddirection;
  int is_day;
  int weathercode;
}

@Collection()
class users {
  String email;
  String display_name;
  ImagePath photo_url;
  String uid;
  DateTime created_time;
  String phone_number;
  DocumentReference<equipos> equipoRef;
  String rol;
}

@Collection()
class equipos {
  String nombre;
  String ciudad;
  String capitan;
  String portero;
  int cantidadMiembros;
  String ownerId;
  DateTime created_time;
}

@Collection()
class canchas {
  String nombre;
  String ubicacion;
  double precio;
  String descripcion;
  bool activa;
}

@Collection()
class reservas {
  String canchaId;
  String canchaNombre;
  String userId;
  DateTime fecha;
  String horaInicio;
  String horaFin;
  String estado;
  DateTime created_time;
}

@Collection()
class partidos {
  DateTime fecha;
  String hora;
  String estado;
  int golesLocal;
  int golesVisita;
  DocumentReference<canchas> canchaRef;
  DocumentReference<equipos> equipoLocalRef;
  DocumentReference<equipos> equipoVisitaRef;
  DateTime created_time;
}

@Collection()
class galeria {
  String titulo;
  ImagePath imagen;
  String descripcion;
  DateTime created_time;
}

@AppState()
class appState {
  @persisted
  String ultimoCodigoReserva;
}

final auth = FirebaseAuth(
  providers: [email],
  signInPage: 'Login',
  homePage: 'HomePage',
  usersCollection: users,
);
