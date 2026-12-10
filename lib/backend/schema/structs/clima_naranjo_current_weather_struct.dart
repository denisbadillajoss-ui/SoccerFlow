// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ClimaNaranjoCurrentWeather
class ClimaNaranjoCurrentWeatherStruct extends FFFirebaseStruct {
  ClimaNaranjoCurrentWeatherStruct({
    /// ClimaNaranjoCurrentWeather.time
    String? time,

    /// ClimaNaranjoCurrentWeather.interval
    int? interval,

    /// ClimaNaranjoCurrentWeather.temperature
    double? temperature,

    /// ClimaNaranjoCurrentWeather.windspeed
    double? windspeed,

    /// ClimaNaranjoCurrentWeather.winddirection
    int? winddirection,

    /// ClimaNaranjoCurrentWeather.is_day
    int? isDay,

    /// ClimaNaranjoCurrentWeather.weathercode
    int? weathercode,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _time = time,
        _interval = interval,
        _temperature = temperature,
        _windspeed = windspeed,
        _winddirection = winddirection,
        _isDay = isDay,
        _weathercode = weathercode,
        super(firestoreUtilData);

  // "time" field.
  String? _time;
  String get time => _time ?? '';
  set time(String? val) => _time = val;

  bool hasTime() => _time != null;

  // "interval" field.
  int? _interval;
  int get interval => _interval ?? 0;
  set interval(int? val) => _interval = val;

  void incrementInterval(int amount) => interval = interval + amount;

  bool hasInterval() => _interval != null;

  // "temperature" field.
  double? _temperature;
  double get temperature => _temperature ?? 0.0;
  set temperature(double? val) => _temperature = val;

  void incrementTemperature(double amount) =>
      temperature = temperature + amount;

  bool hasTemperature() => _temperature != null;

  // "windspeed" field.
  double? _windspeed;
  double get windspeed => _windspeed ?? 0.0;
  set windspeed(double? val) => _windspeed = val;

  void incrementWindspeed(double amount) => windspeed = windspeed + amount;

  bool hasWindspeed() => _windspeed != null;

  // "winddirection" field.
  int? _winddirection;
  int get winddirection => _winddirection ?? 0;
  set winddirection(int? val) => _winddirection = val;

  void incrementWinddirection(int amount) =>
      winddirection = winddirection + amount;

  bool hasWinddirection() => _winddirection != null;

  // "is_day" field.
  int? _isDay;
  int get isDay => _isDay ?? 0;
  set isDay(int? val) => _isDay = val;

  void incrementIsDay(int amount) => isDay = isDay + amount;

  bool hasIsDay() => _isDay != null;

  // "weathercode" field.
  int? _weathercode;
  int get weathercode => _weathercode ?? 0;
  set weathercode(int? val) => _weathercode = val;

  void incrementWeathercode(int amount) => weathercode = weathercode + amount;

  bool hasWeathercode() => _weathercode != null;

  static ClimaNaranjoCurrentWeatherStruct fromMap(Map<String, dynamic> data) =>
      ClimaNaranjoCurrentWeatherStruct(
        time: data['time'] as String?,
        interval: castToType<int>(data['interval']),
        temperature: castToType<double>(data['temperature']),
        windspeed: castToType<double>(data['windspeed']),
        winddirection: castToType<int>(data['winddirection']),
        isDay: castToType<int>(data['is_day']),
        weathercode: castToType<int>(data['weathercode']),
      );

  static ClimaNaranjoCurrentWeatherStruct? maybeFromMap(dynamic data) => data
          is Map
      ? ClimaNaranjoCurrentWeatherStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'time': _time,
        'interval': _interval,
        'temperature': _temperature,
        'windspeed': _windspeed,
        'winddirection': _winddirection,
        'is_day': _isDay,
        'weathercode': _weathercode,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'time': serializeParam(
          _time,
          ParamType.String,
        ),
        'interval': serializeParam(
          _interval,
          ParamType.int,
        ),
        'temperature': serializeParam(
          _temperature,
          ParamType.double,
        ),
        'windspeed': serializeParam(
          _windspeed,
          ParamType.double,
        ),
        'winddirection': serializeParam(
          _winddirection,
          ParamType.int,
        ),
        'is_day': serializeParam(
          _isDay,
          ParamType.int,
        ),
        'weathercode': serializeParam(
          _weathercode,
          ParamType.int,
        ),
      }.withoutNulls;

  static ClimaNaranjoCurrentWeatherStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ClimaNaranjoCurrentWeatherStruct(
        time: deserializeParam(
          data['time'],
          ParamType.String,
          false,
        ),
        interval: deserializeParam(
          data['interval'],
          ParamType.int,
          false,
        ),
        temperature: deserializeParam(
          data['temperature'],
          ParamType.double,
          false,
        ),
        windspeed: deserializeParam(
          data['windspeed'],
          ParamType.double,
          false,
        ),
        winddirection: deserializeParam(
          data['winddirection'],
          ParamType.int,
          false,
        ),
        isDay: deserializeParam(
          data['is_day'],
          ParamType.int,
          false,
        ),
        weathercode: deserializeParam(
          data['weathercode'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ClimaNaranjoCurrentWeatherStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ClimaNaranjoCurrentWeatherStruct &&
        time == other.time &&
        interval == other.interval &&
        temperature == other.temperature &&
        windspeed == other.windspeed &&
        winddirection == other.winddirection &&
        isDay == other.isDay &&
        weathercode == other.weathercode;
  }

  @override
  int get hashCode => const ListEquality().hash([
        time,
        interval,
        temperature,
        windspeed,
        winddirection,
        isDay,
        weathercode
      ]);
}

ClimaNaranjoCurrentWeatherStruct createClimaNaranjoCurrentWeatherStruct({
  String? time,
  int? interval,
  double? temperature,
  double? windspeed,
  int? winddirection,
  int? isDay,
  int? weathercode,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ClimaNaranjoCurrentWeatherStruct(
      time: time,
      interval: interval,
      temperature: temperature,
      windspeed: windspeed,
      winddirection: winddirection,
      isDay: isDay,
      weathercode: weathercode,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ClimaNaranjoCurrentWeatherStruct? updateClimaNaranjoCurrentWeatherStruct(
  ClimaNaranjoCurrentWeatherStruct? climaNaranjoCurrentWeather, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    climaNaranjoCurrentWeather
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addClimaNaranjoCurrentWeatherStructData(
  Map<String, dynamic> firestoreData,
  ClimaNaranjoCurrentWeatherStruct? climaNaranjoCurrentWeather,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (climaNaranjoCurrentWeather == null) {
    return;
  }
  if (climaNaranjoCurrentWeather.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      climaNaranjoCurrentWeather.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final climaNaranjoCurrentWeatherData =
      getClimaNaranjoCurrentWeatherFirestoreData(
          climaNaranjoCurrentWeather, forFieldValue);
  final nestedData = climaNaranjoCurrentWeatherData
      .map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      climaNaranjoCurrentWeather.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getClimaNaranjoCurrentWeatherFirestoreData(
  ClimaNaranjoCurrentWeatherStruct? climaNaranjoCurrentWeather, [
  bool forFieldValue = false,
]) {
  if (climaNaranjoCurrentWeather == null) {
    return {};
  }
  final firestoreData = mapToFirestore(climaNaranjoCurrentWeather.toMap());

  // Add any Firestore field values
  mapToFirestore(climaNaranjoCurrentWeather.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getClimaNaranjoCurrentWeatherListFirestoreData(
  List<ClimaNaranjoCurrentWeatherStruct>? climaNaranjoCurrentWeathers,
) =>
    climaNaranjoCurrentWeathers
        ?.map((e) => getClimaNaranjoCurrentWeatherFirestoreData(e, true))
        .toList() ??
    [];
