import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  @override
  Widget build(BuildContext context) {
    String text = "TAP services";

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
                onPressed: () {
                  FlutterBackgroundService().invoke('setAsForeground');
                },
                child: Text('Foreground services')),
            ElevatedButton(
                onPressed: () {
                  FlutterBackgroundService().invoke('setAsBackground');
                },
                child: Text('Background services')),
            ElevatedButton(
                onPressed: () async {
                  final service = FlutterBackgroundService();
                  bool isRunning = await service.isRunning();
                  if (isRunning) {
                    service.invoke('stopService');
                  } else {
                    service.startService();
                  }

                  setState(() {
                    if (!isRunning) {
                      text = "Stop services";
                    } else {
                      text = "Start services";
                    }
                  });
                },
                child: Text(text))
          ],
        ),
      ),
    );
  }
}
