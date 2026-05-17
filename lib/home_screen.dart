import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/slider_provider.dart';


final hello = Provider<String>((ref){
  return 'Subscribe';
});

final age = Provider<int>((ref){
  return 22;
});


class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final subscribe = ref.watch(hello);

    print('build');

    // final tempAge = ref.watch(age);
    return Scaffold( 
      appBar: AppBar(),
      // body: Center(child: Text(subscribe+ " " + tempAge.toString(),style: TextStyle(fontSize: 50),),),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(builder: (context,ref,child){
            print('build eye');
            final slider = ref.watch(sliderProvider.select((state)=>state.showPassword));
            return InkWell(
              onTap: (){
                final stateProvider = ref.read(sliderProvider.notifier);
                stateProvider.state = stateProvider.state.copyWith(showPassword: !slider);
              },
              child: Container(
                height: 200,
                width: 200,
                child: slider ? Icon(Icons.remove_red_eye) : Icon(Icons.image),
              ),
            );
          }), 

          Consumer(builder: (context,ref,child){
            print('slider');
            final slider = ref.watch(sliderProvider.select((state) => state.slider));
            return Container(
              height: 200,
              width: 200,
              color: Colors.red.withOpacity(slider),
            );
          }),
          Consumer(
              builder: (context,ref,child){
                final slider = ref.watch(sliderProvider.select((state)=>state.slider));
                return Slider(value: slider, onChanged: (value){
                  final stateProvider = ref.read(sliderProvider.notifier);
                  stateProvider.state = stateProvider.state.copyWith(slider: value);

                });
              })
        ],
      ),

    );
  }
}
