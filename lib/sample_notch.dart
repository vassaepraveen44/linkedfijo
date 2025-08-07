import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:gradient_borders/gradient_borders.dart';

class SampleNotch extends StatelessWidget {
  const SampleNotch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    button(
                        index: 0,
                        onPressed: () {},
                        buttonWidth: 150,
                        buttonText: ''),
                    button(
                        index: 1,
                        onPressed: () {},
                        buttonWidth: 150,
                        buttonText: ''),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    button(
                        index: 2,
                        onPressed: () {},
                        buttonWidth: 150,
                        buttonText: ''),
                    button(
                        index: 3,
                        onPressed: () {},
                        buttonWidth: 150,
                        buttonText: ''),
                  ],
                ),
              ],
            ),
            Center(
              child: Align(
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: const CircleBorder(),
                    ),
                    onPressed: () {},
                    child:
                        const SizedBox(), // Empty SizedBox since no child content needed
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget button(
    {required VoidCallback onPressed,
    required double buttonWidth,
    required String buttonText,
    required int index}) {
  return Center(
    child: ClipPath(
      clipper: MyCustomClipper(index: index),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.pink,
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
          ),
          width: buttonWidth,
          height: 100,
        ),
      ),
    ),
  );
}

class MyCustomClipper extends CustomClipper<Path> {
  int index = 0;

  MyCustomClipper({required this.index});

  @override
  Path getClip(Size size) {
    var controlPoint = const Offset(50, 50);
    var endPoint = Offset(size.width - 58, size.height);

    var endPoint1 = const Offset(0, 53);

    var endPoint2 = Offset(size.width, 58);

    var endPoint3 = const Offset(58, 0);

    List listOfPaths = [
      Path()
        ..lineTo(size.width, 0)
        ..lineTo(size.width, 53)
        // ..lineTo(0, size.height)
        ..quadraticBezierTo(size.width / 2 + 20, 58, endPoint.dx, endPoint.dy)
        ..lineTo(0, size.height)
        ..close(),
      Path()
        ..lineTo(size.width, 0)
        ..lineTo(size.width, size.height)
        ..lineTo(58, size.height)
        // ..lineTo(0, size.height)
        ..quadraticBezierTo(
            controlPoint.dx, controlPoint.dy, endPoint1.dx, endPoint1.dy)
        ..lineTo(0, size.height)
        ..lineTo(0, 58)
        ..close(),
      Path()
        ..lineTo(size.width - 58, 0)
        // ..lineTo(size.width, size.wid/2)
        // ..lineTo(0, size.height)
        ..quadraticBezierTo(size.width / 2 + 20, 52, endPoint2.dx, endPoint2.dy)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close(),
      Path()
        ..moveTo(size.width, 0)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..lineTo(0, 58)
        ..quadraticBezierTo(
            controlPoint.dx, controlPoint.dy, endPoint3.dx, endPoint3.dy)
        // ..lineTo(0, 0)
        ..close(),
    ];

    return listOfPaths[index];
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class RoundedButton extends StatefulWidget {
  RoundedButton({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _RoundedButtonState createState() => _RoundedButtonState();
}

class _RoundedButtonState extends State<RoundedButton> {
  int counter = 0;

  void _counter() {
    setState(() {
      counter = counter + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Center(
                child: ClipPath(
                  clipper: CustomClipperButton(),
                  child: Stack(
                    children: [
                      InkWell(
                        onTap: _counter,
                        child: Container(
                          width: 300,
                          height: 150,
                          color: Colors.purple[900],
                          child: Container(
                            width: 200,
                            height: 100,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.purple[300]!,
                                  spreadRadius: 0,
                                  blurRadius: 20.0,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -70,
                        right: -90,
                        child: Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.purple[800]!,
                                spreadRadius: 5,
                                blurRadius: 20.0,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            "You Pressed $counter times",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          )
        ],
      ),
    );
  }
}

class CustomClipperButton extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    var path = Path();
    path.moveTo(0, size.height * 0.2);
    path.lineTo(0, size.height * 0.8);
    path.quadraticBezierTo(0, size.height, size.width * 0.1, size.height);
    path.lineTo(size.width * 0.7 - 10, size.height);
    path.quadraticBezierTo(
        size.width * 0.7, size.height, size.width * 0.7, size.height * 0.95);
    path.quadraticBezierTo(size.width * 0.7, size.height * 0.30,
        size.width - 10, size.height * 0.3);
    path.quadraticBezierTo(
        size.width, size.height * 0.3, size.width, size.height * 0.3 - 10);
    path.lineTo(size.width, size.height * 0.2);
    path.quadraticBezierTo(size.width, 0, size.width * 0.9, 0);
    path.lineTo(size.width * 0.1, 0);
    path.quadraticBezierTo(0, 0, 0, size.height * 0.2);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}

class Anotherexample extends StatelessWidget {
  const Anotherexample({super.key});
//A model of the button to save some lines of code
  Widget button(
      {required VoidCallback onPressed,
      required double buttonWidth,
      required String buttonText}) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
          decoration: BoxDecoration(
            // border: GradientBoxBorder(gradient: ThemeConstants.kAppGradient),
            gradient: ThemeConstants.containerBackgroundGradient,
            borderRadius: BorderRadius.circular(50.0),
          ),
          width: buttonWidth,
          // padding: const EdgeInsets.all(3.0),
          height: 80,
          child: Center(child: Text("hello"))),
    );
  }

  @override
  Widget build(BuildContext context) {
    double buttonWidth = MediaQuery.of(context).size.width *
        0.5; //getting half of the current width for each button
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 170,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  children: [
                    //two rows, each one with 2 buttons

                    Row(
                      children: [
                        button(
                          onPressed: () {},
                          buttonWidth: buttonWidth,
                          buttonText: 'button1',
                        ),
                        button(
                          onPressed: () {},
                          buttonWidth: buttonWidth,
                          buttonText: 'button2',
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        button(
                          onPressed: () {},
                          buttonWidth: buttonWidth,
                          buttonText: 'button3',
                        ),
                        button(
                          onPressed: () {},
                          buttonWidth: buttonWidth,
                          buttonText: 'button4',
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  //a container to give a white space around the inner widget
                  width: 190,
                  height: 100,
                  decoration: const BoxDecoration(
                    border: GradientBoxBorder(
                        gradient: ThemeConstants.kAppGradient),
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                    // width: 120,
                    // height: 110,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // backgroundColor: Colors.red,
                        shape: const CircleBorder(),
                      ),
                      onPressed: () {},
                      child: Image.asset(
                        ImageConstants.seemore,
                        scale: 4,
                        fit: BoxFit.cover,
                      ), // Empty SizedBox since no child content needed
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    ;
  }
}
