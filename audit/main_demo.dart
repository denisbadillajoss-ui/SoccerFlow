// Entrypoint exclusivo para revisión local: nunca inicializa soccerflow.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soccer_flow/main.dart' show MyApp;
import 'package:soccer_flow/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: const FirebaseOptions(
    apiKey: 'demo-api-key', appId: '1:123:web:audit', messagingSenderId: '123',
    projectId: 'demo-soccerflow-audit', authDomain: 'localhost',
    storageBucket: 'demo-soccerflow-audit.appspot.com',
  ));
  if (Firebase.app().options.projectId != 'demo-soccerflow-audit') {
    throw StateError('Solo se permite el proyecto demo local');
  }
  const proposed = bool.fromEnvironment('AUDIT_PROPOSED_RULES');
  const resetSession = bool.fromEnvironment('AUDIT_RESET_SESSION');
  await FirebaseAuth.instance.useAuthEmulator('127.0.0.1', proposed ? 9098 : 9099);
  FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', proposed ? 8081 : 8080);
  FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: false);
  // Keep a demo session across browser reloads. Reset only when explicitly requested.
  if (resetSession) await FirebaseAuth.instance.signOut();
  final state = FFAppState();
  await state.initializePersistedState();
  if (resetSession) state.ultimoCodigoReserva = '';
  runApp(ChangeNotifierProvider.value(value: state, child: MyApp()));
}
