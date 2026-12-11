
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferencias = SharedPreferencesAsync();

  bool modoOscuro = false;

  try {
    modoOscuro =
        await preferencias.getBool('modo_oscuro') ?? false;
  } catch (e) {
    debugPrint('No se pudo recuperar el tema: $e');
  }

  runApp(MyApp(modoOscuroInicial: modoOscuro));
}

class MyApp extends StatefulWidget {
  final bool modoOscuroInicial;

  const MyApp({
    super.key,
    this.modoOscuroInicial = false,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final preferencias = SharedPreferencesAsync();

  late bool modoOscuro;
  bool guardando = false;

  @override
  void initState() {
    super.initState();
    modoOscuro = widget.modoOscuroInicial;
  }

  Future<void> cambiarTema(bool valor) async {
    if (guardando) return;

    setState(() => guardando = true);

    try {
      await preferencias.setBool('modo_oscuro', valor);

      if (!mounted) return;

      setState(() => modoOscuro = valor);
    } finally {
      if (mounted) {
        setState(() => guardando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cocina Fácil SP',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF285943),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF285943),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      themeMode: modoOscuro
          ? ThemeMode.dark
          : ThemeMode.light,

      home: HomeScreen(
        modoOscuro: modoOscuro,
        guardandoTema: guardando,
        onCambiarTema: cambiarTema,
      ),
    );
  }
}
