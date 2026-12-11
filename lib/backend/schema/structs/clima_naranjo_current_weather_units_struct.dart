// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ClimaNaranjoCurrentWeatherUnits
class ClimaNaranjoCurrentWeatherUnitsStruct extends FFFirebaseStruct {
  ClimaNaranjoCurrentWeatherUnitsStruct({
    /// ClimaNaranjoCurrentWeatherUnits.time
    String? time,

    /// ClimaNaranjoCurrentWeatherUnits.interval
    String? interval,

    /// ClimaNaranjoCurrentWeatherUnits.temperature
    String? temperature,

    /// ClimaNaranjoCurrentWeatherUnits.windspeed
    String? windspeed,

    /// ClimaNaranjoCurrentWeatherUnits.winddirection
    String? winddirection,

    /// ClimaNaranjoCurrentWeatherUnits.is_day
    String? isDay,

    /// ClimaNaranjoCurrentWeatherUnits.weathercode
    String? weathercode,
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
  String? _interval;
  String get interval => _interval ?? '';
  set interval(String? val) => _interval = val;

  bool hasInterval() => _interval != null;

  // "temperature" field.
  String? _temperature;
  String get temperature => _temperature ?? '';
  set temperature(String? val) => _temperature = val;

  bool hasTemperature() => _temperature != null;

  // "windspeed" field.
  String? _windspeed;
  String get windspeed => _windspeed ?? '';
  set windspeed(String? val) => _windspeed = val;

  bool hasWindspeed() => _windspeed != null;

  // "winddirection" field.
  String? _winddirection;
  String get winddirection => _winddirection ?? '';
  set winddirection(String? val) => _winddirection = val;

  bool hasWinddirection() => _winddirection != null;

  // "is_day" field.
  String? _isDay;
  String get isDay => _isDay ?? '';
  set isDay(String? val) => _isDay = val;

  bool hasIsDay() => _isDay != null;

  // "weathercode" field.
  String? _weathercode;
  String get weathercode => _weathercode ?? '';
  set weathercode(String? val) => _weathercode = val;

  bool hasWeathercode() => _weathercode != null;

  static ClimaNaranjoCurrentWeatherUnitsStruct fromMap(
          Map<String, dynamic> data) =>
      ClimaNaranjoCurrentWeatherUnitsStruct(
        time: data['time'] as String?,
        interval: data['interval'] as String?,
        temperature: data['temperature'] as String?,
        windspeed: data['windspeed'] as String?,
        winddirection: data['winddirection'] as String?,
        isDay: data['is_day'] as String?,
        weathercode: data['weathercode'] as String?,
      );

  static ClimaNaranjoCurrentWeatherUnitsStruct? maybeFromMap(dynamic data) =>
      data is Map
          ? ClimaNaranjoCurrentWeatherUnitsStruct.fromMap(
              data.cast<String, dynamic>())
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
          ParamType.String,
        ),
        'temperature': serializeParam(
          _temperature,
          ParamType.String,
        ),
        'windspeed': serializeParam(
          _windspeed,
          ParamType.String,
        ),
        'winddirection': serializeParam(
          _winddirection,
          ParamType.String,
        ),
        'is_day': serializeParam(
          _isDay,
          ParamType.String,
        ),
        'weathercode': serializeParam(
          _weathercode,
          ParamType.String,
        ),
      }.withoutNulls;

  static ClimaNaranjoCurrentWeatherUnitsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ClimaNaranjoCurrentWeatherUnitsStruct(
        time: deserializeParam(
          data['time'],
          ParamType.String,
          false,
        ),
        interval: deserializeParam(
          data['interval'],
          ParamType.String,
          false,
        ),
        temperature: deserializeParam(
          data['temperature'],
          ParamType.String,
          false,
        ),
        windspeed: deserializeParam(
          data['windspeed'],
          ParamType.String,
          false,
        ),
        winddirection: deserializeParam(
          data['winddirection'],
          ParamType.String,
          false,
        ),
        isDay: deserializeParam(
          data['is_day'],
          ParamType.String,
          false,
        ),
        weathercode: deserializeParam(
          data['weathercode'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ClimaNaranjoCurrentWeatherUnitsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ClimaNaranjoCurrentWeatherUnitsStruct &&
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

ClimaNaranjoCurrentWeatherUnitsStruct
    createClimaNaranjoCurrentWeatherUnitsStruct({
  String? time,
  String? interval,
  String? temperature,
  String? windspeed,
  String? winddirection,
  String? isDay,
  String? weathercode,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
        ClimaNaranjoCurrentWeatherUnitsStruct(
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

ClimaNaranjoCurrentWeatherUnitsStruct?
    updateClimaNaranjoCurrentWeatherUnitsStruct(
  ClimaNaranjoCurrentWeatherUnitsStruct? climaNaranjoCurrentWeatherUnits, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
        climaNaranjoCurrentWeatherUnits
          ?..firestoreUtilData = FirestoreUtilData(
            clearUnsetFields: clearUnsetFields,
            create: create,
          );

void addClimaNaranjoCurrentWeatherUnitsStructData(
  Map<String, dynamic> firestoreData,
  ClimaNaranjoCurrentWeatherUnitsStruct? climaNaranjoCurrentWeatherUnits,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (climaNaranjoCurrentWeatherUnits == null) {
    return;
  }
  if (climaNaranjoCurrentWeatherUnits.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      climaNaranjoCurrentWeatherUnits.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final climaNaranjoCurrentWeatherUnitsData =
      getClimaNaranjoCurrentWeatherUnitsFirestoreData(
          climaNaranjoCurrentWeatherUnits, forFieldValue);
  final nestedData = climaNaranjoCurrentWeatherUnitsData
      .map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      climaNaranjoCurrentWeatherUnits.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getClimaNaranjoCurrentWeatherUnitsFirestoreData(
  ClimaNaranjoCurrentWeatherUnitsStruct? climaNaranjoCurrentWeatherUnits, [
  bool forFieldValue = false,
]) {
  if (climaNaranjoCurrentWeatherUnits == null) {
    return {};
  }
  final firestoreData = mapToFirestore(climaNaranjoCurrentWeatherUnits.toMap());

  // Add any Firestore field values
  mapToFirestore(climaNaranjoCurrentWeatherUnits.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getClimaNaranjoCurrentWeatherUnitsListFirestoreData(
  List<ClimaNaranjoCurrentWeatherUnitsStruct>? climaNaranjoCurrentWeatherUnitss,
) =>
    climaNaranjoCurrentWeatherUnitss
        ?.map((e) => getClimaNaranjoCurrentWeatherUnitsFirestoreData(e, true))
        .toList() ??
    [];
