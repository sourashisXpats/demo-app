import 'package:flutter/material.dart';
import 'package:flutter_demo/gen/assets.gen.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rive/rive.dart';

class RiveAnimationScreen extends StatefulHookConsumerWidget {
  const RiveAnimationScreen({super.key});

  @override
  ConsumerState<RiveAnimationScreen> createState() =>
      _RiveAnimationScreenState();
}

class _RiveAnimationScreenState extends ConsumerState<RiveAnimationScreen> {
  File? _riveFile;
  RiveWidgetController? _riveWidgetController;
  NumberInput? _numberInput;

  Future<void> _loadRiveFile() async {
    _riveFile = await File.asset(Assets.animations.skills, riveFactory: Factory.rive);
    _riveWidgetController = RiveWidgetController(_riveFile!);
    _numberInput =
        _riveWidgetController?.stateMachine.number('Level', path: null);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _loadRiveFile();
  }

  @override
  void dispose() {
    _riveWidgetController?.dispose();
    _numberInput?.dispose();
    _riveFile?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Stack(
            children: [
              Positioned.fill(
                  child: RiveWidget(controller: _riveWidgetController!)),
              Positioned.fill(
                  bottom: 32,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ElevatedButton(
                          onPressed: () {
                            _numberInput?.value = 0;
                          },
                          child: Text("Step 1")),
                      ElevatedButton(
                          onPressed: () {
                            _numberInput?.value = 1;
                          },
                          child: Text("Step 2")),
                      ElevatedButton(
                          onPressed: () {
                            _numberInput?.value = 2;
                          },
                          child: Text("Step 3")),
                    ],
                  ))
            ],
          ),
        ));
  }
}
