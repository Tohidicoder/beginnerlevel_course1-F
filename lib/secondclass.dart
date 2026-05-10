// import 'package:flutter/material.dart';

// class TestEx1 extends StatelessWidget {
//   const TestEx1({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Simple text Demo.',
//          textAlign: TextAlign.center,
//          style:TextStyle(
//           color:Colors.blue,
//           fontSize:34.0,
//           fontStyle: FontStyle.italic,
//           decoration: TextDecoration.underline),

//           )
//           ),
//       ),
    
//   }
// }



import 'package:flutter/material.dart';

class TestEx1 extends StatelessWidget {
  const TestEx1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Simple text Demo.',
          textAlign: TextAlign.start,
          style: TextStyle(
            color: Colors.blue,
            fontSize: 34.0,
            fontStyle: FontStyle.italic,
            decoration: TextDecoration.underline,
          ),
        ),
        centerTitle: true,
      ),
    );
  }
}




