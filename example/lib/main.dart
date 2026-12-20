import 'package:material_ui/material_ui.dart';
import 'package:flutter_app_badge/flutter_app_badge.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flutter_app_badge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('flutter_app_badge'),
        ),
        body: ListView(
          children: [
            for (int i in [10, 1, 0, -1])
              ListTile(
                onTap: () => FlutterAppBadge.count(i),
                leading: Icon(i > 0 ? Icons.add : Icons.remove),
                title: Text('FlutterAppBadge.count($i)'),
              ),
          ],
        ),
      ),
    );
  }
}
