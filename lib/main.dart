import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/page/page_bloc.dart';
import 'blocs/page/page_event.dart';
import 'blocs/cart/cart_bloc.dart';
import 'screens/dynamic_page_screen.dart';

void main() {
  runApp(const WidgetRenderingEngineApp());
}

class WidgetRenderingEngineApp extends StatelessWidget {
  const WidgetRenderingEngineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Rendering Engine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => PageBloc()..add(LoadPageData()),
          ),
          BlocProvider(
            create: (context) => CartBloc(),
          ),
        ],
        child: const DynamicPageScreen(),
      ),
    );
  }
}
