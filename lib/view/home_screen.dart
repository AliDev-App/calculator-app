import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calculator/provider/cal_provider.dart';
import '../res/mybutton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<CalProvider>(
          builder: (context, provider, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // User Input
                SizedBox(height: height * 0.17),
                Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(
                    right: 12,
                    top: 20,
                    bottom: 10,
                  ),
                  child: Text(
                    provider.userinput.isEmpty ? '0' : provider.userinput,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: height * 0.06,
                    ),
                  ),
                ),

                // Answer
                Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 12, bottom: 20),
                  child: Text(
                    provider.answer,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: height * 0.04,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const Divider(color: Colors.white24),

                // Row 1: AC, +/-, %, /
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MyButton(
                      title: 'AC',
                      color: Colors.grey,
                      onPress: () => provider.clear(),
                    ),
                    MyButton(
                      title: '+/-',
                      color: Colors.grey,
                      onPress: () => provider.toggleSign(),
                    ),
                    MyButton(
                      title: '%',
                      color: Colors.grey,
                      onPress: () => provider.addInput('%'),
                    ),
                    MyButton(
                      title: '/',
                      color: Colors.orangeAccent,
                      onPress: () => provider.addInput('/'),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),

                // Row 2: 7, 8, 9, x
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MyButton(
                      title: '7',
                      color: Colors.grey,
                      onPress: () => provider.addInput('7'),
                    ),
                    MyButton(
                      title: '8',
                      color: Colors.grey,
                      onPress: () => provider.addInput('8'),
                    ),
                    MyButton(
                      title: '9',
                      color: Colors.grey,
                      onPress: () => provider.addInput('9'),
                    ),
                    MyButton(
                      title: 'x',
                      color: Colors.orangeAccent,
                      onPress: () => provider.addInput('x'),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),

                // Row 3: 4, 5, 6, -
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MyButton(
                      title: '4',
                      color: Colors.grey,
                      onPress: () => provider.addInput('4'),
                    ),
                    MyButton(
                      title: '5',
                      color: Colors.grey,
                      onPress: () => provider.addInput('5'),
                    ),
                    MyButton(
                      title: '6',
                      color: Colors.grey,
                      onPress: () => provider.addInput('6'),
                    ),
                    MyButton(
                      title: '-',
                      color: Colors.orangeAccent,
                      onPress: () => provider.addInput('-'),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),

                // Row 4: 1, 2, 3, +
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MyButton(
                      title: '1',
                      color: Colors.grey,
                      onPress: () => provider.addInput('1'),
                    ),
                    MyButton(
                      title: '2',
                      color: Colors.grey,
                      onPress: () => provider.addInput('2'),
                    ),
                    MyButton(
                      title: '3',
                      color: Colors.grey,
                      onPress: () => provider.addInput('3'),
                    ),
                    MyButton(
                      title: '+',
                      color: Colors.orangeAccent,
                      onPress: () => provider.addInput('+'),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),

                // Row 5: 0, ., DEL, =
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MyButton(
                      title: '0',
                      color: Colors.grey,
                      onPress: () => provider.addInput('0'),
                    ),
                    MyButton(
                      title: '.',
                      color: Colors.grey,
                      onPress: () => provider.addInput('.'),
                    ),
                    MyButton(
                      title: 'DEL',
                      color: Colors.grey,
                      onPress: () => provider.delete(),
                    ),
                    MyButton(
                      title: '=',
                      color: Colors.orangeAccent,
                      onPress: () => provider.calculate(),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
