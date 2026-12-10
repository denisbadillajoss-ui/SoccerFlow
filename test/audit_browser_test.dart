@TestOn('browser')
library;

import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_web/firebase_core_web.dart';
import 'package:firebase_auth_web/firebase_auth_web.dart';
import 'package:cloud_firestore_web/cloud_firestore_web.dart';
import 'package:shared_preferences_web/shared_preferences_web.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:soccer_flow/app_state.dart';
import 'package:soccer_flow/auth/firebase_auth/auth_util.dart';
import 'package:soccer_flow/auth/firebase_auth/firebase_user_provider.dart';
import 'package:soccer_flow/flutter_flow/nav/nav.dart';
import 'package:soccer_flow/main.dart';

const demoProject = 'demo-soccerflow-audit';
const proposedRules = bool.fromEnvironment('AUDIT_PROPOSED_RULES');
const firestorePort = proposedRules ? 8081 : 8080;
const authPort = proposedRules ? 9098 : 9099;
const sizes = <Size>[
  Size(320,568), Size(360,640), Size(375,667), Size(390,844),
  Size(393,852), Size(412,915), Size(430,932), Size(768,1024),
];
const longName = 'Asociación Deportiva Soccer Flow de Naranjo con nombre de equipo muy largo';
late String uid;
late String fixtureEmail;
late GoRouter router;
String currentPath(WidgetTester tester) => MyApp.of(tester.element(find.byType(MaterialApp))).getRoute();

Future<void> adminWrite(String path, Map<String, dynamic> fields) async {
  final response = await http.patch(
    Uri.parse('http://127.0.0.1:$firestorePort/v1/projects/$demoProject/databases/(default)/documents/$path'),
    headers: {'Authorization':'Bearer owner','Content-Type':'application/json'},
    body: jsonEncode({'fields':fields}),
  );
  if (response.statusCode != 200) throw StateError('Emulator seed: ${response.statusCode}');
}

Future<void> frames(WidgetTester tester, [int count = 8]) async {
  for (var i=0;i<count;i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds:100)));
    await tester.pump(const Duration(milliseconds:100));
  }
}

Future<void> open(WidgetTester tester, String route, Size size, {double scale=1, double keyboard=0}) async {
  await tester.runAsync(() async {
    if(route=='/login' || route=='/registro') {
      await FirebaseAuth.instance.signOut();
    } else if(FirebaseAuth.instance.currentUser?.uid!=uid) {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email:fixtureEmail,password:'AuditTest123!');
    }
  });
  currentUser=SoccerFlowFirebaseUser(FirebaseAuth.instance.currentUser);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  tester.binding.platformDispatcher.textScaleFactorTestValue=scale;
  final notifier = AppStateNotifier.instance;
  notifier.update(SoccerFlowFirebaseUser(FirebaseAuth.instance.currentUser));
  notifier.showSplashImage = false;
  notifier.clearRedirectLocation();
  await tester.pumpWidget(ChangeNotifierProvider.value(
    value: FFAppState(),
    child: MyApp(),
  ));
  await frames(tester,2);
  final material = tester.widget<MaterialApp>(find.byType(MaterialApp));
  router=material.routerConfig! as GoRouter;
  MyApp.of(tester.element(find.byType(MaterialApp))).setLocale('es');
  router.go(route);
  await frames(tester);
}

Future<void> close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  router.dispose();
  tester.view.resetPhysicalSize();
  tester.view.resetDevicePixelRatio();
  tester.view.resetViewInsets();
  tester.binding.platformDispatcher.clearTextScaleFactorTestValue();
}

Future<void> tapText(WidgetTester tester, String text) async {
  final target=find.text(text).first;
  await tester.ensureVisible(target);
  await tester.pump();
  await tester.tap(target);
  await frames(tester,15);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  setUpAll(() async {
    final registrar = Registrar();
    FirebaseCoreWeb.registerWith(registrar);
    FirebaseAuthWeb.registerWith(registrar);
    FirebaseFirestoreWeb.registerWith(registrar);
    SharedPreferencesPlugin.registerWith(registrar);
    print('AUDIT: initialize demo Firebase');
    // No production configuration is imported or used.
    await Firebase.initializeApp(options: const FirebaseOptions(
      apiKey:'demo-api-key', appId:'1:123:web:audit', messagingSenderId:'123',
      projectId:demoProject, authDomain:'localhost', storageBucket:'$demoProject.appspot.com',
    ));
    assert(Firebase.app().options.projectId == demoProject);
    print('AUDIT: connect auth emulator');
    await FirebaseAuth.instance.useAuthEmulator('127.0.0.1',authPort);
    print('AUDIT: connect Firestore emulator');
    FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1',firestorePort);
    FirebaseFirestore.instance.settings = const Settings(persistenceEnabled:false);
    await FFAppState().initializePersistedState();
    print('AUDIT: create local fixture user');
    fixtureEmail='layout-${DateTime.now().microsecondsSinceEpoch}@example.test';
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email:fixtureEmail,password:'AuditTest123!');
    uid = credential.user!.uid;
    print('AUDIT: seed local data');
    currentUser = SoccerFlowFirebaseUser(credential.user);
    await adminWrite('users/$uid', {
      'uid':{'stringValue':uid},'email':{'stringValue':credential.user!.email!},
      'display_name':{'stringValue':'Persona de prueba local'},
      'phone_number':{'stringValue':'88888888'},
      'equipoRef':{'referenceValue':'projects/$demoProject/databases/(default)/documents/equipos/audit-team'},
    });
    await adminWrite('equipos/audit-team', {
      'nombre':{'stringValue':longName},'ownerId':{'stringValue':uid},
      'ciudad':{'stringValue':'Naranjo'},'capitan':{'stringValue':'Capitán de prueba local con nombre largo'},
      'portero':{'stringValue':'Portero de prueba local con nombre largo'},'cantidadMiembros':{'integerValue':'12'},
    });
    await adminWrite('equipos/other-team', {
      'nombre':{'stringValue':'Otro equipo local para comprobar búsqueda'},
      'ownerId':{'stringValue':'other-local-owner'},'cantidadMiembros':{'integerValue':'7'},
    });
    await adminWrite('canchas/audit-court', {
      'nombre':{'stringValue':'Cancha de prueba local con nombre largo'},
      'activa':{'booleanValue':true},'ubicacion':{'stringValue':'Ubicación de prueba local'},
      'descripcion':{'stringValue':'Solo datos del emulador'},'precio':{'doubleValue':0},
    });
  });

  final routes = <String,String>{
    'Login':'/login','Registro':'/registro','HomePage':'/',
    'MiEquipo':'/miEquipo','Equipos':'/equipos',
    'DetallesEquipos':'/detallesEquipos?equipoRef=audit-team',
    'crearequipo':'/crearEquipo?equipoRef=audit-team',
    'Canchas':'/canchas','reservacancha':'/reservacancha?canchaRef=audit-court',
    'Partidos':'/partidos','Galeria':'/galeria',
  };
  for (final entry in routes.entries) {
    for (final size in sizes) {
      testWidgets('${entry.key} ${size.width.toInt()}x${size.height.toInt()} no rendering exceptions', (tester) async {
        await open(tester,entry.value,size);
        expect(tester.takeException(),isNull);
        final scrolls=find.byType(Scrollable);
        if(scrolls.evaluate().isNotEmpty) {
          await tester.drag(scrolls.first,const Offset(0,-700));
          await frames(tester,2);
          expect(tester.takeException(),isNull);
        }
        await close(tester);
      });
    }
  }
  for(final route in ['/login','/registro','/crearEquipo?equipoRef=audit-team']) {
    testWidgets('$route keyboard and 1.5 text scale', (tester) async {
      await open(tester,route,const Size(320,568),scale:1.5,keyboard:250);
      expect(tester.takeException(),isNull);
      await close(tester);
    });
  }
  testWidgets('MiEquipo without team remains navigable', (tester) async {
    await tester.runAsync(() => adminWrite('users/$uid',{
      'uid':{'stringValue':uid},'display_name':{'stringValue':'Usuario sin equipo'},
      'phone_number':{'stringValue':'88888888'},
    }));
    await open(tester,'/miEquipo',const Size(320,568));
    expect(find.text('Crear Equipo'),findsOneWidget);
    expect(tester.takeException(),isNull);
    await tester.scrollUntilVisible(find.text('Cerrar sesión'),200);
    expect(find.text('Cerrar sesión').hitTestable(),findsOneWidget);
    await close(tester);
  });
  testWidgets('Flow Login credentials then logout protects private route', (tester) async {
    await open(tester,'/login',const Size(390,844));
    try {
      await tester.enterText(find.byType(TextFormField).at(0),fixtureEmail);
      await tester.enterText(find.byType(TextFormField).at(1),'AuditTest123!');
      await tapText(tester,'Entrar');
      expect(FirebaseAuth.instance.currentUser?.uid,uid);
      expect(currentPath(tester),isIn(['/','/homePage']));
      router.go('/miEquipo'); await frames(tester);
      await tapText(tester,'Cerrar sesión');
      await tester.tap(find.widgetWithText(TextButton,'Cerrar sesión'));
      await frames(tester,15);
      expect(FirebaseAuth.instance.currentUser,isNull);
      print('AUDIT logout: global=${currentUser?.uid}, routerUser=${AppStateNotifier.instance.user?.uid}');
      await frames(tester,25);
      router.go('/miEquipo'); await frames(tester);
      expect(currentPath(tester),'/login');
      expect(tester.takeException(),isNull);
    } finally { await close(tester); }
  });
  testWidgets('Flow active session continues without overwriting profile', (tester) async {
    await open(tester,'/',const Size(390,844));
    try {
      final before=await tester.runAsync(() => FirebaseFirestore.instance.doc('users/$uid').get());
      router.go('/registro'); await frames(tester);
      expect(find.text('Ya hay una sesión activa'),findsOneWidget);
      await tapText(tester,'Continuar con mi cuenta');
      expect(FirebaseAuth.instance.currentUser?.uid,uid);
      expect(currentPath(tester),isIn(['/','/homePage']));
      final profile=await tester.runAsync(() => FirebaseFirestore.instance.doc('users/$uid').get());
      expect(profile!.data(),before!.data());
      expect(tester.takeException(),isNull);
    } finally { await close(tester); }
  });
  testWidgets('Flow active session explicitly logs out to register another', (tester) async {
    await open(tester,'/',const Size(390,844));
    try {
      router.go('/registro'); await frames(tester);
      await tapText(tester,'Cerrar sesión y registrar otra cuenta');
      expect(FirebaseAuth.instance.currentUser,isNull);
      expect(FFAppState().ultimoCodigoReserva,isEmpty);
      expect(find.byType(TextFormField),findsNWidgets(4));
      expect(tester.takeException(),isNull);
    } finally { await close(tester); }
  });
  testWidgets('Flow registration invalid fields creates no account', (tester) async {
    await open(tester,'/registro',const Size(390,844));
    try {
      await tapText(tester,'Registrarme');
      expect(FirebaseAuth.instance.currentUser,isNull);
      expect(currentPath(tester),'/registro');
      expect(tester.takeException(),isNull);
    } finally { await close(tester); }
  });
  testWidgets('Flow new registration must complete UID profile before Home', (tester) async {
    await open(tester,'/registro',const Size(390,844));
    try {
      final fields=find.byType(TextFormField);
      await tester.enterText(fields.at(0),'Nuevo usuario local');
      await tester.enterText(fields.at(1),'88888888');
      await tester.enterText(fields.at(2),'signup-${DateTime.now().microsecondsSinceEpoch}@example.test');
      await tester.enterText(fields.at(3),'AuditTest123!');
      await tapText(tester,'Registrarme');
      print('AUDIT signup UID: auth=${FirebaseAuth.instance.currentUser?.uid}, global=${currentUser?.uid}, ref=${currentUserReference?.path}');
      expect(tester.takeException(),isNull);
      expect(currentPath(tester),isIn(['/','/homePage']));
      final newUid=FirebaseAuth.instance.currentUser!.uid;
      final profile=await tester.runAsync(() => FirebaseFirestore.instance.doc('users/$newUid').get());
      expect(profile!.data()!['uid'],newUid);
      expect(profile.data()!['display_name'],'Nuevo usuario local');
      expect(profile.data()!['phone_number'],'88888888');
    } finally { await close(tester); }
  });
  testWidgets('Flow MiEquipo long name small screen and navigation icons', (tester) async {
    await tester.runAsync(() => adminWrite('users/$uid',{
      'uid':{'stringValue':uid},'display_name':{'stringValue':'Persona de prueba local'},
      'phone_number':{'stringValue':'88888888'},
      'equipoRef':{'referenceValue':'projects/$demoProject/databases/(default)/documents/equipos/audit-team'},
    }));
    await open(tester,'/miEquipo',const Size(320,568),scale:1.5);
    try {
      expect(find.text(longName),findsOneWidget);
      for(final label in ['Ver partidos','Editar equipo','Cerrar sesión']) {
        await tester.ensureVisible(find.text(label)); await tester.pump();
        expect(find.text(label).hitTestable(),findsOneWidget);
      }
      await tester.tap(find.byIcon(Icons.sports_soccer)); await frames(tester);
      expect(currentPath(tester),'/equipos');
      await tester.tap(find.byIcon(Icons.account_circle)); await frames(tester);
      expect(currentPath(tester),'/miEquipo');
      await tester.tap(find.byIcon(Icons.home)); await frames(tester);
      expect(currentPath(tester),isIn(['/','/homePage']));
      await tester.tap(find.byIcon(Icons.home)); await frames(tester,2);
      expect(router.canPop(),isFalse);
      expect(tester.takeException(),isNull);
    } finally { await close(tester); }
  });
  testWidgets('Flow selected team search details and return', (tester) async {
    await open(tester,'/equipos',const Size(320,568));
    try {
      await tester.enterText(find.byType(TextFormField).first,longName);
      await frames(tester,25);
      await tester.tap(find.byIcon(Icons.search)); await frames(tester);
      final teamLabel=find.byWidgetPredicate((widget) => widget is Text && widget.data==longName);
      expect(teamLabel,findsOneWidget);
      expect(find.text('Otro equipo local para comprobar búsqueda'),findsNothing);
      await tester.ensureVisible(teamLabel); await tester.pump();
      final card=find.ancestor(of:teamLabel,matching:find.byType(InkWell)).first;
      final viewport=find.ancestor(of:card,matching:find.byType(Scrollable)).first;
      final visibleCard=tester.getRect(card).intersect(tester.getRect(viewport));
      expect(visibleCard.isEmpty,isFalse);
      await tester.tapAt(visibleCard.center); await frames(tester);
      expect(currentPath(tester),'/detallesEquipos');
      expect(find.text(longName),findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back)); await frames(tester);
      expect(currentPath(tester),'/equipos');
      expect(tester.takeException(),isNull);
    } finally { await close(tester); }
  });
  if(proposedRules) {
    testWidgets('Team create edit and reload preserves document identity', (tester) async {
      final freshEmail='team-${DateTime.now().microsecondsSinceEpoch}@example.test';
      await tester.runAsync(() async {
        final account=await FirebaseAuth.instance.createUserWithEmailAndPassword(email:freshEmail,password:'AuditTest123!');
        uid=account.user!.uid;
        fixtureEmail=freshEmail;
        await adminWrite('users/$uid',{
          'uid':{'stringValue':uid},'display_name':{'stringValue':'Propietario local'},'phone_number':{'stringValue':'88888888'},
        });
      });
      await open(tester,'/miEquipo',const Size(390,844));
      try {
        await tapText(tester,'Crear Equipo');
        final fields=find.byType(TextFormField);
        for(var i=0;i<5;i++) {
          await tester.enterText(fields.at(i),['Equipo local nuevo','Naranjo','Capitán local','Portero local','12'][i]);
        }
        await tapText(tester,'CREAR MI EQUIPO');
        await frames(tester,30);
        expect(currentPath(tester),'/miEquipo');
        expect(find.text('Equipo local nuevo'),findsOneWidget);
        final profile=await tester.runAsync(() => FirebaseFirestore.instance.doc('users/$uid').get());
        expect((profile!.data()!['equipoRef'] as DocumentReference).path,'equipos/$uid');
        await tapText(tester,'Editar equipo');
        expect(tester.widget<TextFormField>(fields.first).controller!.text,'Equipo local nuevo');
        await tester.enterText(fields.first,'Equipo local editado');
        await tapText(tester,'Guardar cambios');
        expect(currentPath(tester),'/miEquipo');
        router.go('/homePage'); await frames(tester,2);
        router.go('/miEquipo'); await frames(tester);
        expect(find.text('Equipo local editado'),findsOneWidget);
        final teams=await tester.runAsync(() => FirebaseFirestore.instance.collection('equipos').where('ownerId',isEqualTo:uid).get());
        expect(teams!.docs.length,1);
        expect(teams.docs.single.id,uid);
        expect(tester.takeException(),isNull);
      } finally { await close(tester); }
    });
    testWidgets('Recovery missing profile preserves authenticated UID', (tester) async {
      await open(tester,'/',const Size(390,844));
      try {
        final account=await tester.runAsync(() => FirebaseAuth.instance.createUserWithEmailAndPassword(
          email:'missing-${DateTime.now().microsecondsSinceEpoch}@example.test',password:'AuditTest123!'));
        final missingUid=account!.user!.uid;
        await frames(tester);
        router.go('/registro'); await frames(tester);
        await tapText(tester,'Continuar con mi cuenta');
        final fields=find.byType(TextFormField);
        await tester.enterText(fields.at(0),'Perfil recuperado local');
        await tester.enterText(fields.at(1),'88888888');
        await tester.enterText(fields.at(3),'AuditTest123!');
        await tapText(tester,'Recuperar perfil');
        expect(tester.takeException(),isNull);
        expect(FirebaseAuth.instance.currentUser?.uid,missingUid);
        expect(currentPath(tester),isIn(['/','/homePage']));
        final profile=await tester.runAsync(() => FirebaseFirestore.instance.doc('users/$missingUid').get());
        expect(profile!.data()!['uid'],missingUid);
        expect(profile.data()!['display_name'],'Perfil recuperado local');
      } finally { await close(tester); }
    });
  }
}
