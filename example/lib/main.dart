import 'package:material_ui/material_ui.dart';
import 'package:unique_mobile_id/unique_mobile_id.dart';

void main() => runApp(const MyApp());

/// Shows the identifier of the device.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final Future<String?> _deviceId = UniqueMobileId().getDeviceId();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('unique_mobile_id')),
        body: Center(
          child: FutureBuilder<String?>(
            future: _deviceId,
            builder: (context, snapshot) {
              if (snapshot.hasError) return Text('Error: ${snapshot.error}');
              if (snapshot.connectionState != ConnectionState.done) {
                return const CircularProgressIndicator();
              }
              return SelectableText(snapshot.data ?? 'Not available yet');
            },
          ),
        ),
      ),
    );
  }
}
