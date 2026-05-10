// import 'package:flutter/material.dart';

// class LDraggable extends StatefulWidget {
//   @override
//   _LDraggableState createState() => _LDraggableState();
// }

// class _LDraggableState extends State<LDraggable> {
//   bool isSuccessful = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Draggable Demo"),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,
//       ),

//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           // 🔵 DRAGGABLE (FLUTTER LOGO)
//           Expanded(
//             child: Center(
//               child: isSuccessful
//                   ? SizedBox()
//                   : Draggable<String>(
//                       data: "Flutter",

//                       child: FlutterLogo(size: 100),

//                       feedback: Material(
//                         color: Colors.transparent,
//                         child: FlutterLogo(size: 100),
//                       ),

//                       childWhenDragging: Opacity(
//                         opacity: 0.3,
//                         child: FlutterLogo(size: 100),
//                       ),
//                     ),
//             ),
//           ),

//           // 🟢 DRAG TARGET AREA
//           Expanded(
//             child: DragTarget<String>(
//               onWillAccept: (data) => true,

//               onAccept: (data) {
//                 setState(() {
//                   isSuccessful = true;
//                 });
//               },

//               builder: (context, candidateData, rejectedData) {
//                 return Center(
//                   child: isSuccessful
//                       ? Container(
//                           padding: EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.green.withOpacity(0.3),
//                             borderRadius: BorderRadius.circular(20),
//                           ),

//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               FlutterLogo(size: 100),

//                               SizedBox(height: 10),

//                               IconButton(
//                                 icon: Icon(Icons.close),
//                                 color: Colors.red,
//                                 onPressed: () {
//                                   setState(() {
//                                     isSuccessful = false;
//                                   });
//                                 },
//                               ),
//                             ],
//                           ),
//                         )
//                       : Container(
//                           height: 200,
//                           width: 200,

//                           decoration: BoxDecoration(
//                             color: Colors.deepPurple.withOpacity(0.2),
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(
//                               color: Colors.deepPurple,
//                               width: 2,
//                             ),
//                           ),

//                           child: Center(
//                             child: Text(
//                               "DROP HERE",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.deepPurple,
//                               ),
//                             ),
//                           ),
//                         ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:math';

// import 'package:flutter/material.dart';

// class LDraggable extends StatefulWidget {
//   @override
//   State<LDraggable> createState() => _LDraggableState();
// }

// class _LDraggableState extends State<LDraggable> {
//   bool isSuccessful = false;

//   double topPosition = 100;
//   double leftPosition = 100;

//   double logoSize = 100;
//   double rotation = 0;

//   final Random random = Random();

//   void crazyAnimation() {
//     setState(() {
//       // 🔥 کوچک شدن
//       logoSize = 60;

//       // 🔥 چرخش
//       rotation += 1;

//       // 🔥 فرار کردن
//       topPosition = random.nextDouble() * 500;
//       leftPosition = random.nextDouble() * 250;
//     });

//     Future.delayed(Duration(milliseconds: 300), () {
//       setState(() {
//         // 🔥 دوباره بزرگ شدن
//         logoSize = 130;
//       });
//     });

//     Future.delayed(Duration(milliseconds: 600), () {
//       setState(() {
//         logoSize = 100;
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Crazy Flutter Logo"),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,
//       ),

//       body: Stack(
//         children: [
//           // BACKGROUND
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.deepPurple.shade200, Colors.purple.shade50],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),

//           // 🔵 DRAGGABLE LOGO
//           AnimatedPositioned(
//             duration: Duration(milliseconds: 500),

//             top: topPosition,
//             left: leftPosition,

//             child: Draggable<String>(
//               data: "Flutter",

//               feedback: Material(
//                 color: Colors.transparent,
//                 child: FlutterLogo(size: logoSize),
//               ),

//               childWhenDragging: Opacity(
//                 opacity: 0.3,
//                 child: FlutterLogo(size: logoSize),
//               ),

//               child: GestureDetector(
//                 onTap: crazyAnimation,

//                 child: AnimatedRotation(
//                   turns: rotation,

//                   duration: Duration(milliseconds: 500),

//                   child: AnimatedContainer(
//                     duration: Duration(milliseconds: 500),

//                     padding: EdgeInsets.all(20),

//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(30),

//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.deepPurple.withOpacity(0.3),
//                           blurRadius: 20,
//                           offset: Offset(0, 10),
//                         ),
//                       ],
//                     ),

//                     child: FlutterLogo(size: logoSize),
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // 🟢 DRAG TARGET
//           Align(
//             alignment: Alignment.bottomCenter,

//             child: Padding(
//               padding: EdgeInsets.only(bottom: 50),

//               child: DragTarget<String>(
//                 onWillAccept: (data) => true,

//                 onAccept: (data) {
//                   setState(() {
//                     isSuccessful = true;
//                   });
//                 },

//                 builder: (context, candidateData, rejectedData) {
//                   return Container(
//                     height: 200,
//                     width: 200,

//                     decoration: BoxDecoration(
//                       color: Colors.deepPurple.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(25),

//                       border: Border.all(color: Colors.deepPurple, width: 3),
//                     ),

//                     child: Center(
//                       child: Text(
//                         isSuccessful ? "SUCCESS 🎉" : "DROP HERE",

//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.deepPurple,
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:math';

import 'package:flutter/material.dart';

class LDraggable extends StatefulWidget {
  @override
  State<LDraggable> createState() => _LDraggableState();
}

class _LDraggableState extends State<LDraggable> with WidgetsBindingObserver {
  bool isSuccessful = false;

  double topPosition = 100;
  double leftPosition = 100;

  double logoSize = 100;
  double rotation = 0;

  final Random random = Random();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      crazyAnimation();
    }
  }

  void crazyAnimation() {
    setState(() {
      // کوچک شدن شدید
      logoSize = 40;

      // چرخش زیاد
      rotation += 2;

      // فرار کردن
      topPosition = random.nextDouble() * 500;
      leftPosition = random.nextDouble() * 250;
    });

    // 🔥 بعد بزرگ شود
    Future.delayed(Duration(milliseconds: 250), () {
      setState(() {
        logoSize = 180;
      });
    });

    Future.delayed(Duration(milliseconds: 600), () {
      setState(() {
        logoSize = 100;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crazy Flutter Logo"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple.shade200, Colors.purple.shade50],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 🔵 LOGO
          AnimatedPositioned(
            duration: Duration(milliseconds: 500),

            curve: Curves.elasticOut,

            top: topPosition,
            left: leftPosition,

            child: Draggable<String>(
              data: "Flutter",

              feedback: Material(
                color: Colors.transparent,
                child: FlutterLogo(size: logoSize),
              ),

              childWhenDragging: Opacity(
                opacity: 0.3,
                child: FlutterLogo(size: logoSize),
              ),

              child: GestureDetector(
                onTap: crazyAnimation,

                child: AnimatedRotation(
                  turns: rotation,

                  duration: Duration(milliseconds: 700),

                  curve: Curves.easeInOut,

                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 700),

                    curve: Curves.elasticOut,

                    padding: EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.4),
                          blurRadius: 25,
                          offset: Offset(0, 15),
                        ),
                      ],
                    ),

                    child: FlutterLogo(size: logoSize),
                  ),
                ),
              ),
            ),
          ),

          // 🟢 TARGET
          Align(
            alignment: Alignment.bottomCenter,

            child: Padding(
              padding: EdgeInsets.only(bottom: 50),

              child: DragTarget<String>(
                onWillAccept: (data) => true,

                onAccept: (data) {
                  setState(() {
                    isSuccessful = true;
                  });
                },

                builder: (context, candidateData, rejectedData) {
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 400),

                    height: 200,
                    width: 200,

                    decoration: BoxDecoration(
                      color: isSuccessful
                          ? Colors.green.withOpacity(0.3)
                          : Colors.deepPurple.withOpacity(0.2),

                      borderRadius: BorderRadius.circular(25),

                      border: Border.all(
                        color: isSuccessful ? Colors.green : Colors.deepPurple,
                        width: 3,
                      ),
                    ),

                    child: Center(
                      child: Text(
                        isSuccessful ? "SUCCESS 🎉" : "DROP HERE",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isSuccessful
                              ? Colors.green
                              : Colors.deepPurple,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
