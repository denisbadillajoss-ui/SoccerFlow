// API calls. Each function is one call: its parameters are the call's
// variables (with defaults); the URL, headers, query and body read them as
// $name. An @ApiGroup class shares its base URL, headers and fields
// (variables) with the calls in it. Pages call one by name, e.g.
// GetUser(id: userId, outputAs: 'user'), or Group.Call(...), and read a
// response field as user.email. Add, edit, rename or delete calls here, then
// ./fft push.

climaNaranjo() => Get(
  'https://api.open-meteo.com/v1/forecast?latitude=10.1&longitude=-84.38&current_weather=true',
  parseAs: ClimaNaranjo,
);
