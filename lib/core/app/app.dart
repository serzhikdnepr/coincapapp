import 'package:coincapapp/application/config/assets/assets_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../../configs/app.dart';
import '../../di/di.dart' as di;

import '../../generated/l10n.dart';
import '../router/app_router.dart';

class MyApp extends StatefulWidget {

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    App.init(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<AssetsBloc>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,

        builder: (context, child) {
          return child ?? const SizedBox.shrink();
        },
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('uk'),
        ],
        theme: ThemeData.light(),
      ),
    );
  }
}
