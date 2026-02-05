import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo/app_state.dart';
import 'package:flutter_demo/features/demo/home_screen.dart';
import 'package:flutter_demo/features/demo/search_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class SliderScreen extends ConsumerWidget {
  const SliderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Sliders"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // -------------- show pass ------------------
          Consumer(builder: (context, ref, child) {
            final slider = ref.watch(sliderProvider.select((state) => state.showPass));
            debugPrint("--------------- show pass build");
            return InkWell(
              onTap: (){
                final stateProvider = ref.read(sliderProvider.notifier);
                stateProvider.state = stateProvider.state.copyWith(showPass: !slider);
              },
              child: SizedBox(
                height: 100,
                width: 100,
                child: slider ? Icon(Icons.remove_red_eye) : Icon(Icons.remove_red_eye_outlined),
              ),
            );
          }),
          // ------------ container with result ---------------------
          Consumer(builder: (context, ref, child) {
            final counter = ref.watch(cntr);
            final slider = ref.watch(sliderProvider);
            return Container(
              height: 200,
              width: 200,
              color: Theme.of(context).colorScheme.primary.withOpacity(slider.slider),
              child: Center(child: Text(counter.toString(), style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold
              ),)),
            );
          }),
      
          // ------------ slider -------------------
          Consumer(builder: (context, ref, child) {
            final slider = ref.watch(sliderProvider.select((state) => state.slider));
             debugPrint("--------------- show slider build");
            return Slider(value: slider, onChanged: (value){
              final stateProvider = ref.read(sliderProvider.notifier);
              stateProvider.state = stateProvider.state.copyWith(slider: value);
            });
          }),

          // ---------- search---------------
          Consumer(builder: (context, ref, child) {
            final search = ref.watch(searchProvider);
            debugPrint("--------------- show search build");
            return Text(search.search ,style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic
              ),);
          }),
          
          Consumer(builder: (context, ref, child) {
            return TextField(
              onChanged: (value) {
                ref.read(searchProvider.notifier).search(value);
              },
            );
          }),
        ],
      ),
    );
  }
}