import 'package:flutter/material.dart';

import 'game/game_controller.dart';
import 'ui/game_shell.dart';
import 'ui/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TarkadSimulatorApp());
}

class TarkadSimulatorApp extends StatelessWidget {
  const TarkadSimulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TARKAD'S SIM",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const _GameLoader(),
    );
  }
}

class _GameLoader extends StatefulWidget {
  const _GameLoader();

  @override
  State<_GameLoader> createState() => _GameLoaderState();
}

class _GameLoaderState extends State<_GameLoader> {
  late final Future<GameController> _controller = GameController.load();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GameController>(
      future: _controller,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline_rounded, size: 52),
                    const SizedBox(height: 16),
                    const Text('Não foi possível abrir seu save.'),
                    const SizedBox(height: 8),
                    Text('${snapshot.error}', textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return GameShell(controller: snapshot.data!);
      },
    );
  }
}
