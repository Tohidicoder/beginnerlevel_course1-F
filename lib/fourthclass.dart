// import 'package:flutter/material.dart';

// class ButtonPageEx1 extends StatefulWidget {
//   @override
//   _ButtonPageEx1State createState() => _ButtonPageEx1State();
// }

// class _ButtonPageEx1State extends State<ButtonPageEx1> {
//   List<bool> toggleValues1 = [true, false, false];
//   int dropdownValues1 = 1;
//   int dropdownValues2 = 1;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Buttons Demo")),
//       body: GridView.count(
//         crossAxisCount: 2,
//         childAspectRatio: 1 / 0.7,
//         children: [
//           // Material Button (Updated)
//           ButtonWidgetEx1(
//             name: "Material Button",
//             child: ElevatedButton(onPressed: () {}, child: Text("BUTTON APP")),
//           ),

//           // Raw Material Button
//           ButtonWidgetEx1(
//             name: "Raw Material Button",
//             child: RawMaterialButton(
//               onPressed: () {},
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               fillColor: Colors.deepOrange,
//               child: Padding(
//                 padding: EdgeInsets.all(10),
//                 child: Text(
//                   "BUTTON APP",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ),

//           // FlatButton → TextButton (NEW)
//           ButtonWidgetEx1(
//             name: "Text Button",
//             child: TextButton(
//               onPressed: () {},
//               style: TextButton.styleFrom(backgroundColor: Colors.deepPurple),
//               child: Text("BUTTON APP", style: TextStyle(color: Colors.white)),
//             ),
//           ),

//           // OutlineButton → OutlinedButton (NEW)
//           ButtonWidgetEx1(
//             name: "Outlined Button",
//             child: OutlinedButton(
//               onPressed: () {},
//               style: OutlinedButton.styleFrom(
//                 side: BorderSide(color: Colors.pink),
//               ),
//               child: Text("BUTTON APP", style: TextStyle(color: Colors.pink)),
//             ),
//           ),

//           // RaisedButton → ElevatedButton (NEW)
//           ButtonWidgetEx1(
//             name: "Elevated Button",
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//               child: Text("BUTTON APP"),
//             ),
//           ),

//           // Icon Button
//           ButtonWidgetEx1(
//             name: "Icon Button",
//             child: IconButton(
//               onPressed: () {},
//               icon: Icon(Icons.restaurant_menu),
//               color: Colors.red,
//             ),
//           ),

//           // Toggle Button
//           ButtonWidgetEx1(
//             name: "Toggle Button",
//             child: ToggleButtons(
//               isSelected: toggleValues1,
//               onPressed: (index) {
//                 setState(() {
//                   toggleValues1[index] = !toggleValues1[index];
//                 });
//               },
//               children: [
//                 Icon(Icons.ac_unit),
//                 Icon(Icons.translate),
//                 Icon(Icons.satellite),
//               ],
//             ),
//           ),

//           // Popup Menu
//           ButtonWidgetEx1(
//             name: "Popup Menu",
//             child: PopupMenuButton(
//               itemBuilder: (_) => [
//                 PopupMenuItem(child: Text("Item 1")),
//                 PopupMenuItem(child: Text("Item 2")),
//                 PopupMenuItem(child: Text("Item 3")),
//                 PopupMenuItem(child: Text("Item 4")),
//               ],
//             ),
//           ),

//           // Dropdown Button
//           ButtonWidgetEx1(
//             name: "Dropdown Button",
//             child: DropdownButton<int>(
//               value: dropdownValues1,
//               onChanged: (value) {
//                 setState(() {
//                   dropdownValues1 = value!;
//                 });
//               },
//               items: [
//                 DropdownMenuItem(value: 1, child: Text("Value 1")),
//                 DropdownMenuItem(value: 2, child: Text("Value 2")),
//                 DropdownMenuItem(value: 3, child: Text("Value 3")),
//                 DropdownMenuItem(value: 3, child: Text("Value 4")),
//               ],
//             ),
//           ),

//           // Dropdown بدون خط
//           ButtonWidgetEx1(
//             name: "No Underline Dropdown",
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<int>(
//                 value: dropdownValues2,
//                 onChanged: (value) {
//                   setState(() {
//                     dropdownValues2 = value!;
//                   });
//                 },
//                 items: [
//                   DropdownMenuItem(value: 1, child: Text("Value 1")),
//                   DropdownMenuItem(value: 2, child: Text("Value 2")),
//                   DropdownMenuItem(value: 3, child: Text("Value 3")),
//                   DropdownMenuItem(value: 3, child: Text("Value 4")),
//                 ],
//               ),
//             ),
//           ),

//           // Floating Button
//           ButtonWidgetEx1(
//             name: "Floating Button",
//             child: FloatingActionButton(
//               onPressed: () {},
//               child: Icon(Icons.add),
//             ),
//           ),

//           // Floating Extended Button
//           ButtonWidgetEx1(
//             name: "Extended FAB",
//             child: FloatingActionButton.extended(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => Scaffold(
//                       appBar: AppBar(title: Text("New Page")),
//                       body: Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [BackButton(), CloseButton()],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//               label: Text("More Buttons Example"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Card Widget
// class ButtonWidgetEx1 extends StatelessWidget {
//   final String name;
//   final Widget child;

//   const ButtonWidgetEx1({required this.name, required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.all(10),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             name,
//             textAlign: TextAlign.center,
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 10),
//           child,
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class ButtonPageEx1 extends StatefulWidget {
  @override
  _ButtonPageEx1State createState() => _ButtonPageEx1State();
}

class _ButtonPageEx1State extends State<ButtonPageEx1> {
  List<bool> toggleValues1 = [true, false, false];

  int dropdownValues1 = 1;
  int dropdownValues2 = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: Text("Buttons Demo"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 3,
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.count(
          crossAxisCount: 2,

          // 🔥 FIXED (IMPORTANT)
          childAspectRatio: 1 / 1.05,

          crossAxisSpacing: 10,
          mainAxisSpacing: 10,

          children: [
            ButtonWidgetEx1(
              name: "Material",
              child: ElevatedButton(
                onPressed: () {},
                child: Text("BUTTON APP"),
              ),
            ),

            ButtonWidgetEx1(
              name: "Raw Button",
              child: RawMaterialButton(
                onPressed: () {},
                fillColor: Colors.deepOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    "BUTTON APP",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            ButtonWidgetEx1(
              name: "Text Button",
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(backgroundColor: Colors.deepPurple),
                child: Text(
                  "BUTTON APP",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            ButtonWidgetEx1(
              name: "Outlined",
              child: OutlinedButton(
                onPressed: () {},
                child: Text("BUTTON APP"),
              ),
            ),

            ButtonWidgetEx1(
              name: "Elevated",
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: Text("BUTTON APP"),
              ),
            ),

            ButtonWidgetEx1(
              name: "Icon",
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite),
                color: Colors.red,
              ),
            ),

            ButtonWidgetEx1(
              name: "Toggle",
              child: ToggleButtons(
                isSelected: toggleValues1,
                onPressed: (index) {
                  setState(() {
                    toggleValues1[index] = !toggleValues1[index];
                  });
                },
                children: [
                  Icon(Icons.ac_unit),
                  Icon(Icons.wifi),
                  Icon(Icons.satellite),
                ],
              ),
            ),

            ButtonWidgetEx1(
              name: "Popup",
              child: PopupMenuButton(
                icon: Icon(Icons.more_vert),
                itemBuilder: (_) => [
                  PopupMenuItem(child: Text("Item 1")),
                  PopupMenuItem(child: Text("Item 2")),
                ],
              ),
            ),

            ButtonWidgetEx1(
              name: "Dropdown",
              child: DropdownButton<int>(
                value: dropdownValues1,
                isDense: true,

                onChanged: (value) {
                  setState(() {
                    dropdownValues1 = value!;
                  });
                },

                items: [
                  DropdownMenuItem(value: 1, child: Text("One")),
                  DropdownMenuItem(value: 2, child: Text("Two")),
                  DropdownMenuItem(value: 3, child: Text("Three")),
                  DropdownMenuItem(value: 4, child: Text("Four")),
                ],
              ),
            ),

            ButtonWidgetEx1(
              name: "No Underline",
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: dropdownValues2,
                  isDense: true,

                  onChanged: (value) {
                    setState(() {
                      dropdownValues2 = value!;
                    });
                  },

                  items: [
                    DropdownMenuItem(value: 1, child: Text("One")),
                    DropdownMenuItem(value: 2, child: Text("Two")),
                    DropdownMenuItem(value: 3, child: Text("Three")),
                    DropdownMenuItem(value: 4, child: Text("Four")),
                  ],
                ),
              ),
            ),

            ButtonWidgetEx1(
              name: "FAB",
              child: FloatingActionButton(
                backgroundColor: Colors.deepPurple,
                onPressed: () {},
                child: Icon(Icons.add),
              ),
            ),

            ButtonWidgetEx1(
              name: "Next Page",
              child: FloatingActionButton.extended(
                backgroundColor: Colors.deepPurple,

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NewPage()),
                  );
                },

                icon: Icon(Icons.arrow_forward),
                label: Text("More"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ButtonWidgetEx1 extends StatelessWidget {
  final String name;
  final Widget child;

  const ButtonWidgetEx1({required this.name, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

      child: Padding(
        padding: EdgeInsets.all(10),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: Colors.deepPurple,
              ),
            ),

            SizedBox(height: 8),

            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}

class NewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: Text("New Page"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),

          child: Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: BackButton(color: Colors.blue),
              ),

              SizedBox(width: 15),

              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: CloseButton(color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
