// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ClimaNaranjo
class ClimaNaranjoStruct extends FFFirebaseStruct {
  ClimaNaranjoStruct({
    /// ClimaNaranjo.latitude
    double? latitude,

    /// ClimaNaranjo.longitude
    double? longitude,

    /// ClimaNaranjo.generationtime_ms
    double? generationtimeMs,

    /// ClimaNaranjo.utc_offset_seconds
    int? utcOffsetSeconds,

    /// ClimaNaranjo.timezone
    String? timezone,

    /// ClimaNaranjo.timezone_abbreviation
    String? timezoneAbbreviation,

    /// ClimaNaranjo.elevation
    double? elevation,

    /// ClimaNaranjo.current_weather_units
    ClimaNaranjoCurrentWeatherUnitsStruct? currentWeatherUnits,

    /// ClimaNaranjo.current_weather
    ClimaNaranjoCurrentWeatherStruct? currentWeather,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _latitude = latitude,
        _longitude = longitude,
        _generationtimeMs = generationtimeMs,
        _utcOffsetSeconds = utcOffsetSeconds,
        _timezone = timezone,
        _timezoneAbbreviation = timezoneAbbreviation,
        _elevation = elevation,
        _currentWeatherUnits = currentWeatherUnits,
        _currentWeather = currentWeather,
        super(firestoreUtilData);

  // "latitude" field.
  double? _latitude;
  double get latitude => _latitude ?? 0.0;
  set latitude(double? val) => _latitude = val;

  void incrementLatitude(double amount) => latitude = latitude + amount;

  bool hasLatitude() => _latitude != null;

  // "longitude" field.
  double? _longitude;
  double get longitude => _longitude ?? 0.0;
  set longitude(double? val) => _longitude = val;

  void incrementLongitude(double amount) => longitude = longitude + amount;

  bool hasLongitude() => _longitude != null;

  // "generationtime_ms" field.
  double? _generationtimeMs;
  double get generationtimeMs => _generationtimeMs ?? 0.0;
  set generationtimeMs(double? val) => _generationtimeMs = val;

  void incrementGenerationtimeMs(double amount) =>
      generationtimeMs = generationtimeMs + amount;

  bool hasGenerationtimeMs() => _generationtimeMs != null;

  // "utc_offset_seconds" field.
  int? _utcOffsetSeconds;
  int get utcOffsetSeconds => _utcOffsetSeconds ?? 0;
  set utcOffsetSeconds(int? val) => _utcOffsetSeconds = val;

  void incrementUtcOffsetSeconds(int amount) =>
      utcOffsetSeconds = utcOffsetSeconds + amount;

  bool hasUtcOffsetSeconds() => _utcOffsetSeconds != null;

  // "timezone" field.
  String? _timezone;
  String get timezone => _timezone ?? '';
  set timezone(String? val) => _timezone = val;

  bool hasTimezone() => _timezone != null;

  // "timezone_abbreviation" field.
  String? _timezoneAbbreviation;
  String get timezoneAbbreviation => _timezoneAbbreviation ?? '';
  set timezoneAbbreviation(String? val) => _timezoneAbbreviation = val;

  bool hasTimezoneAbbreviation() => _timezoneAbbreviation != null;

  // "elevation" field.
  double? _elevation;
  double get elevation => _elevation ?? 0.0;
  set elevation(double? val) => _elevation = val;

  void incrementElevation(double amount) => elevation = elevation + amount;

  bool hasElevation() => _elevation != null;

  // "current_weather_units" field.
  ClimaNaranjoCurrentWeatherUnitsStruct? _currentWeatherUnits;
  ClimaNaranjoCurrentWeatherUnitsStruct get currentWeatherUnits =>
      _currentWeatherUnits ?? ClimaNaranjoCurrentWeatherUnitsStruct();
  set currentWeatherUnits(ClimaNaranjoCurrentWeatherUnitsStruct? val) =>
      _currentWeatherUnits = val;

  void updateCurrentWeatherUnits(
      Function(ClimaNaranjoCurrentWeatherUnitsStruct) updateFn) {
    updateFn(_currentWeatherUnits ??= ClimaNaranjoCurrentWeatherUnitsStruct());
  }

  bool hasCurrentWeatherUnits() => _currentWeatherUnits != null;

  // "current_weather" field.
  ClimaNaranjoCurrentWeatherStruct? _currentWeather;
  ClimaNaranjoCurrentWeatherStruct get currentWeather =>
      _currentWeather ?? ClimaNaranjoCurrentWeatherStruct();
  set currentWeather(ClimaNaranjoCurrentWeatherStruct? val) =>
      _currentWeather = val;

  void updateCurrentWeather(
      Function(ClimaNaranjoCurrentWeatherStruct) updateFn) {
    updateFn(_currentWeather ??= ClimaNaranjoCurrentWeatherStruct());
  }

  bool hasCurrentWeather() => _currentWeather != null;

  static ClimaNaranjoStruct fromMap(Map<String, dynamic> data) =>
      ClimaNaranjoStruct(
        latitude: castToType<double>(data['latitude']),
        longitude: castToType<double>(data['longitude']),
        generationtimeMs: castToType<double>(data['generationtime_ms']),
        utcOffsetSeconds: castToType<int>(data['utc_offset_seconds']),
        timezone: data['timezone'] as String?,
        timezoneAbbreviation: data['timezone_abbreviation'] as String?,
        elevation: castToType<double>(data['elevation']),
        currentWeatherUnits: data['current_weather_units']
                is ClimaNaranjoCurrentWeatherUnitsStruct
            ? data['current_weather_units']
            : ClimaNaranjoCurrentWeatherUnitsStruct.maybeFromMap(
                data['current_weather_units']),
        currentWeather:
            data['current_weather'] is ClimaNaranjoCurrentWeatherStruct
                ? data['current_weather']
                : ClimaNaranjoCurrentWeatherStruct.maybeFromMap(
                    data['current_weather']),
      );

  static ClimaNaranjoStruct? maybeFromMap(dynamic data) => data is Map
      ? ClimaNaranjoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'latitude': _latitude,
        'longitude': _longitude,
        'generationtime_ms': _generationtimeMs,
        'utc_offset_seconds': _utcOffsetSeconds,
        'timezone': _timezone,
        'timezone_abbreviation': _timezoneAbbreviation,
        'elevation': _elevation,
        'current_weather_units': _currentWeatherUnits?.toMap(),
        'current_weather': _currentWeather?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'latitude': serializeParam(
          _latitude,
          ParamType.double,
        ),
        'longitude': serializeParam(
          _longitude,
          ParamType.double,
        ),
        'generationtime_ms': serializeParam(
          _generationtimeMs,
          ParamType.double,
        ),
        'utc_offset_seconds': serializeParam(
          _utcOffsetSeconds,
          ParamType.int,
        ),
        'timezone': serializeParam(
          _timezone,
          ParamType.String,
        ),
        'timezone_abbreviation': serializeParam(
          _timezoneAbbreviation,
          ParamType.String,
        ),
        'elevation': serializeParam(
          _elevation,
          ParamType.double,
        ),
        'current_weather_units': serializeParam(
          _currentWeatherUnits,
          ParamType.DataStruct,
        ),
        'current_weather': serializeParam(
          _currentWeather,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static ClimaNaranjoStruct fromSerializableMap(Map<String, dynamic> data) =>
      ClimaNaranjoStruct(
        latitude: deserializeParam(
          data['latitude'],
          ParamType.double,
          false,
        ),
        longitude: deserializeParam(
          data['longitude'],
          ParamType.double,
          false,
        ),
        generationtimeMs: deserializeParam(
          data['generationtime_ms'],
          ParamType.double,
          false,
        ),
        utcOffsetSeconds: deserializeParam(
          data['utc_offset_seconds'],
          ParamType.int,
          false,
        ),
        timezone: deserializeParam(
          data['timezone'],
          ParamType.String,
          false,
        ),
        timezoneAbbreviation: deserializeParam(
          data['timezone_abbreviation'],
          ParamType.String,
          false,
        ),
        elevation: deserializeParam(
          data['elevation'],
          ParamType.double,
          false,
        ),
        currentWeatherUnits: deserializeStructParam(
          data['current_weather_units'],
          ParamType.DataStruct,
          false,
          structBuilder:
              ClimaNaranjoCurrentWeatherUnitsStruct.fromSerializableMap,
        ),
        currentWeather: deserializeStructParam(
          data['current_weather'],
          ParamType.DataStruct,
          false,
          structBuilder: ClimaNaranjoCurrentWeatherStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ClimaNaranjoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ClimaNaranjoStruct &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        generationtimeMs == other.generationtimeMs &&
        utcOffsetSeconds == other.utcOffsetSeconds &&
        timezone == other.timezone &&
        timezoneAbbreviation == other.timezoneAbbreviation &&
        elevation == other.elevation &&
        currentWeatherUnits == other.currentWeatherUnits &&
        currentWeather == other.currentWeather;
  }

  @override
  int get hashCode => const ListEquality().hash([
        latitude,
        longitude,
        generationtimeMs,
        utcOffsetSeconds,
        timezone,
        timezoneAbbreviation,
        elevation,
        currentWeatherUnits,
        currentWeather
      ]);
}

ClimaNaranjoStruct createClimaNaranjoStruct({
  double? latitude,
  double? longitude,
  double? generationtimeMs,
  int? utcOffsetSeconds,
  String? timezone,
  String? timezoneAbbreviation,
  double? elevation,
  ClimaNaranjoCurrentWeatherUnitsStruct? currentWeatherUnits,
  ClimaNaranjoCurrentWeatherStruct? currentWeather,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ClimaNaranjoStruct(
      latitude: latitude,
      longitude: longitude,
      generationtimeMs: generationtimeMs,
      utcOffsetSeconds: utcOffsetSeconds,
      timezone: timezone,
      timezoneAbbreviation: timezoneAbbreviation,
      elevation: elevation,
      currentWeatherUnits: currentWeatherUnits ??
          (clearUnsetFields ? ClimaNaranjoCurrentWeatherUnitsStruct() : null),
      currentWeather: currentWeather ??
          (clearUnsetFields ? ClimaNaranjoCurrentWeatherStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ClimaNaranjoStruct? updateClimaNaranjoStruct(
  ClimaNaranjoStruct? climaNaranjo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    climaNaranjo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addClimaNaranjoStructData(
  Map<String, dynamic> firestoreData,
  ClimaNaranjoStruct? climaNaranjo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (climaNaranjo == null) {
    return;
  }
  if (climaNaranjo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && climaNaranjo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final climaNaranjoData =
      getClimaNaranjoFirestoreData(climaNaranjo, forFieldValue);
  final nestedData =
      climaNaranjoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = climaNaranjo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getClimaNaranjoFirestoreData(
  ClimaNaranjoStruct? climaNaranjo, [
  bool forFieldValue = false,
]) {
  if (climaNaranjo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(climaNaranjo.toMap());

  // Handle nested data for "current_weather_units" field.
  addClimaNaranjoCurrentWeatherUnitsStructData(
    firestoreData,
    climaNaranjo.hasCurrentWeatherUnits()
        ? climaNaranjo.currentWeatherUnits
        : null,
    'current_weather_units',
    forFieldValue,
  );

  // Handle nested data for "current_weather" field.
  addClimaNaranjoCurrentWeatherStructData(
    firestoreData,
    climaNaranjo.hasCurrentWeather() ? climaNaranjo.currentWeather : null,
    'current_weather',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(climaNaranjo.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getClimaNaranjoListFirestoreData(
  List<ClimaNaranjoStruct>? climaNaranjos,
) =>
    climaNaranjos?.map((e) => getClimaNaranjoFirestoreData(e, true)).toList() ??
    [];
