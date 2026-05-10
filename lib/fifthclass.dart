// import 'package:flutter/material.dart';

// class TilePageEx1 extends StatefulWidget {
//   @override
//   _TilePageEx1State createState() => _TilePageEx1State();
// }

// class _TilePageEx1State extends State<TilePageEx1> {
//   bool _selected1 = true;
//   bool _checkBoxValue1 = false;
//   bool _switchValue1 = false;

//   List<bool> _expands1 = [true, false, false, false];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Tile Page Example")),
//       body: ListView(
//         children: <Widget>[
//           // LIST TILE
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "List Tile Ex",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           ListTile(
//             trailing: PopupMenuButton(
//               itemBuilder: (_) => [const PopupMenuItem(child: Text("More Ex"))],
//             ),

//             onLongPress: () {
//               setState(() {
//                 _selected1 = !_selected1;
//               });
//             },

//             selected: _selected1,
//             enabled: true,
//             isThreeLine: true,

//             leading: const CircleAvatar(child: Icon(Icons.person)),

//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const <Widget>[
//                 Text("Internal Factors Consultant Ex"),
//                 Text("Schmitt View"),
//               ],
//             ),

//             title: const Text("Zoe Text"),
//           ),

//           // ABOUT LIST TILE
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "About List Tile Example",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           AboutListTile(
//             applicationName: "Application Name",
//             applicationIcon: const Icon(Icons.ac_unit),
//             icon: const Icon(Icons.star),

//             aboutBoxChildren: <Widget>[
//               const SizedBox(height: 15.0),

//               ListTile(
//                 title: const Text("List Tile Example1"),
//                 leading: const Icon(Icons.help),
//               ),

//               ListTile(
//                 title: const Text("List Tile Example2"),
//                 leading: const Icon(Icons.info),
//               ),

//               ListTile(
//                 title: const Text("List Tile Example3"),
//                 leading: const Icon(Icons.search),
//               ),
//             ],

//             applicationLegalese: "Legal",
//             child: const Text("List Tile Example"),
//             applicationVersion: "1.0.0",
//           ),

//           // CHECKBOX LIST TILE
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "CheckBox List Tile Example",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           CheckboxListTile(
//             onChanged: (t) {
//               setState(() {
//                 _checkBoxValue1 = !_checkBoxValue1;
//               });
//             },

//             selected: _selected1,

//             secondary: IconButton(
//               onPressed: () {},
//               icon: const Icon(Icons.star, color: Colors.orange),
//             ),

//             subtitle: const Text("Suite Icon"),

//             checkColor: Colors.white,
//             activeColor: Colors.red,

//             controlAffinity: ListTileControlAffinity.leading,

//             value: _checkBoxValue1,

//             title: const Text("Example"),
//           ),

//           // SWITCH LIST TILE
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "Switch List Tile",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           SwitchListTile(
//             onChanged: (t) {
//               setState(() {
//                 _switchValue1 = !_switchValue1;
//               });
//             },

//             selected: _selected1,

//             secondary: const Icon(Icons.favorite, color: Colors.pink),

//             value: _switchValue1,

//             activeColor: Colors.green,

//             title: const Text("Example6"),

//             subtitle: const Text("Forward"),
//           ),

//           // EXPANSION TILE
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "Expansion Tile",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           ExpansionTile(
//             title: const Text("Example7"),

//             leading: const Icon(Icons.backup),

//             subtitle: const Text("More Example"),

//             children: const <Widget>[
//               ListTile(title: Text("23232_3333")),
//               ListTile(title: Text("12323_2222")),
//               ListTile(title: Text("23232")),
//             ],
//           ),

//           // EXPANSION PANEL LIST
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "Expansion Panel",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: ExpansionPanelList(
//               expansionCallback: (index, exp) {
//                 setState(() {
//                   _expands1[index] = !_expands1[index];
//                 });
//               },

//               children: List.generate(
//                 _expands1.length,
//                 (i) => ExpansionPanel(
//                   isExpanded: _expands1[i],

//                   headerBuilder: (context, isExpanded) {
//                     return ListTile(title: Text("Example ${i + 1}"));
//                   },

//                   body: const ListTile(title: Text("Example10")),
//                 ),
//               ).toList(),
//             ),
//           ),

//           // GRID TILE
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               "Grid Tile",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//           ),

//           DefaultTextStyle(
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//               fontSize: 16.0,
//             ),

//             child: Container(
//               height: 200.0,
//               padding: const EdgeInsets.all(4.0),

//               child: GridTile(
//                 footer: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: const Text("Example11"),
//                 ),

//                 child: Container(
//                   height: 100.0,
//                   color: Colors.green,

//                   child: const Align(
//                     alignment: Alignment.center,
//                     child: Text("Example13"),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class TilePageEx1 extends StatefulWidget {
  const TilePageEx1({super.key});

  @override
  State<TilePageEx1> createState() => _TilePageEx1State();
}

class _TilePageEx1State extends State<TilePageEx1> {
  bool _selected1 = true;
  bool _checkBoxValue1 = false;
  bool _switchValue1 = false;

  List<bool> _expands1 = [true, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tile Page Example"), centerTitle: true),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(10),

          children: <Widget>[
            // LIST TILE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "List Tile Ex",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: ListTile(
                contentPadding: const EdgeInsets.all(10),

                trailing: PopupMenuButton(
                  itemBuilder: (_) => [
                    const PopupMenuItem(child: Text("More Ex")),
                  ],
                ),

                onLongPress: () {
                  setState(() {
                    _selected1 = !_selected1;
                  });
                },

                selected: _selected1,
                enabled: true,
                isThreeLine: true,

                leading: const CircleAvatar(child: Icon(Icons.person)),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: const <Widget>[
                    Text(
                      "Internal Factors Consultant Ex",
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 4),

                    Text("Schmitt View"),
                  ],
                ),

                title: const Text("Zoe Text"),
              ),
            ),

            // ABOUT LIST TILE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "About List Tile Example",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: AboutListTile(
                applicationName: "Application Name",

                applicationIcon: const Icon(Icons.ac_unit),

                icon: const Icon(Icons.star),

                aboutBoxChildren: <Widget>[
                  const SizedBox(height: 15),

                  ListTile(
                    title: const Text("List Tile Example1"),
                    leading: const Icon(Icons.help),
                  ),

                  ListTile(
                    title: const Text("List Tile Example2"),
                    leading: const Icon(Icons.info),
                  ),

                  ListTile(
                    title: const Text("List Tile Example3"),
                    leading: const Icon(Icons.search),
                  ),
                ],

                applicationLegalese: "Legal",

                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text("List Tile Example"),
                ),

                applicationVersion: "1.0.0",
              ),
            ),

            // CHECKBOX LIST TILE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "CheckBox List Tile Example",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: CheckboxListTile(
                value: _checkBoxValue1,

                onChanged: (t) {
                  setState(() {
                    _checkBoxValue1 = !_checkBoxValue1;
                  });
                },

                selected: _selected1,

                secondary: IconButton(
                  onPressed: () {},

                  icon: const Icon(Icons.star, color: Colors.orange),
                ),

                subtitle: const Text("Suite Icon"),

                checkColor: Colors.white,
                activeColor: Colors.red,

                controlAffinity: ListTileControlAffinity.leading,

                title: const Text("Example"),
              ),
            ),

            // SWITCH LIST TILE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "Switch List Tile",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: SwitchListTile(
                value: _switchValue1,

                onChanged: (t) {
                  setState(() {
                    _switchValue1 = !_switchValue1;
                  });
                },

                selected: _selected1,

                secondary: const Icon(Icons.favorite, color: Colors.pink),

                activeColor: Colors.green,

                title: const Text("Example6"),

                subtitle: const Text("Forward"),
              ),
            ),

            // EXPANSION TILE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "Expansion Tile",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: ExpansionTile(
                title: const Text("Example7"),

                leading: const Icon(Icons.backup),

                subtitle: const Text("More Example"),

                children: const <Widget>[
                  ListTile(title: Text("23232_3333")),

                  ListTile(title: Text("12323_2222")),

                  ListTile(title: Text("23232")),
                ],
              ),
            ),

            // EXPANSION PANEL LIST
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "Expansion Panel",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: Padding(
                padding: const EdgeInsets.all(8),

                child: ExpansionPanelList(
                  expansionCallback: (index, exp) {
                    setState(() {
                      _expands1[index] = !_expands1[index];
                    });
                  },

                  children: List.generate(
                    _expands1.length,

                    (i) => ExpansionPanel(
                      isExpanded: _expands1[i],

                      headerBuilder: (context, isExpanded) {
                        return ListTile(title: Text("Example ${i + 1}"));
                      },

                      body: const ListTile(title: Text("Example10")),
                    ),
                  ).toList(),
                ),
              ),
            ),

            // GRID TILE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),

              child: Text(
                "Grid Tile",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Container(
              height: 200,
              margin: const EdgeInsets.only(bottom: 20),

              child: GridTile(
                footer: Container(
                  padding: const EdgeInsets.all(8),

                  color: Colors.black45,

                  child: const Text(
                    "Example11",
                    textAlign: TextAlign.center,

                    style: TextStyle(color: Colors.white),
                  ),
                ),

                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: const Center(
                    child: Text(
                      "Example13",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
