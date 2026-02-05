import 'package:flutter/material.dart';
import 'package:flutter_demo/features/calling/presentation/providers/calling_provider.dart';
import 'package:flutter_demo/features/demo/home_screen.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CallingScreen extends StatefulHookConsumerWidget {
  const CallingScreen({super.key});

  @override
  ConsumerState<CallingScreen> createState() => _CallingScreenState();
}

class _CallingScreenState extends ConsumerState<CallingScreen> {
  @override
  Widget build(BuildContext context) {
    final textEditingController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Calling Screen"),
      ),
      body: Column(
        children: [
          TextField(
            controller: textEditingController,
            decoration: InputDecoration(
              hintText: "Enter phone number",
            ),
            keyboardType: TextInputType.phone,
            onChanged: (newPhoneNumber) =>
                ref.read(phoneProvider.notifier).state = newPhoneNumber,
          ),
          const SizedBox(
            height: 16,
          ),
          Consumer(builder: (context, ref, child) {
            final val = ref.watch(phoneProvider);
            debugPrint("phone number build ----------------- $val");
            return Text(
              'Phone number: $val',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            );
          }),
          const SizedBox(
            height: 16,
          ),
          Consumer(builder: (context, ref, child) {
            return ElevatedButton(
                onPressed: () {
                  ref.read(launchPhoneDialerProvider
                      .call(phoneNumber: textEditingController.text)
                      .future);
                },
                child: Text("Call"));
          }),
        ],
      ).paddingAll(val: 16),
    );
  }
}
