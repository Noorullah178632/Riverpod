import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view/stateprovidercontroller.dart';

class Stateprovider2 extends ConsumerStatefulWidget {
  const Stateprovider2({super.key});

  @override
  ConsumerState<Stateprovider2> createState() => _Stateprovider2State();
}

class _Stateprovider2State extends ConsumerState<Stateprovider2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Handle multiple state with state provider"),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref, child) {
              print("Eye build");
              final listen = ref.watch(
                sliderProvider.select((state) => state.showPassword),
              );
              return Center(
                child: InkWell(
                  onTap: () {
                    final listenController = ref.read(sliderProvider.notifier);
                    listenController.state = listenController.state.copyWith(
                      showPassword: !listen,
                    );
                  },
                  child: Container(
                    width: 200,
                    height: 100,
                    child: listen
                        ? Icon(Icons.remove_red_eye)
                        : Icon(Icons.image),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 10),
          Consumer(
            builder: (context, ref, child) {
              print("Conttainner build");
              final listen = ref.watch(
                sliderProvider.select((state) => state.slider),
              );

              return Center(
                child: Container(
                  width: 200,
                  height: 100,
                  color: Colors.blue.withOpacity(listen),
                ),
              );
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              print("Slider build");
              final listenValue = ref.watch(
                sliderProvider.select((state) => state.slider),
              );

              return Center(
                child: Container(
                  padding: EdgeInsets.all(20),
                  width: 200,
                  height: 200,
                  child: Slider(
                    value: listenValue,
                    onChanged: (value) {
                      final sliderController = ref.read(
                        sliderProvider.notifier,
                      );
                      sliderController.state = sliderController.state.copyWith(
                        slider: value,
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
