import 'package:flutter/material.dart';

class InputScreenPageEx1 extends StatefulWidget {
  const InputScreenPageEx1({super.key});

  @override
  State<InputScreenPageEx1> createState() => InputScreenPageEx1State();
}

class InputScreenPageEx1State extends State<InputScreenPageEx1> {
  int _groupValue1 = 0;

  bool _checkBoxValue = false;

  bool _switchValue1 = false;

  RangeValues ranges1 = const RangeValues(10, 150);

  RangeLabels labels1 = const RangeLabels("10", "150");

  double _slideValue1 = 0;

  int _step1 = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Input Widgets Example"),
        centerTitle: true,

        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,

        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: <Widget>[
          // RADIO
          buildTitle("Radio Example"),

          buildCard(
            Row(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Radio(
                      activeColor: Colors.deepPurple,

                      groupValue: _groupValue1,
                      value: 0,

                      onChanged: (t) {
                        setState(() {
                          _groupValue1 = t!;
                        });
                      },
                    ),

                    const Text("Male"),
                  ],
                ),

                const SizedBox(width: 20),

                Row(
                  children: <Widget>[
                    Radio(
                      activeColor: Colors.deepPurple,

                      groupValue: _groupValue1,
                      value: 1,

                      onChanged: (t) {
                        setState(() {
                          _groupValue1 = t!;
                        });
                      },
                    ),

                    const Text("Female"),
                  ],
                ),
              ],
            ),
          ),

          // CHECKBOX
          const SizedBox(height: 20),

          buildTitle("Checkbox"),

          buildCard(
            Row(
              children: <Widget>[
                Checkbox(
                  activeColor: Colors.deepPurple,

                  value: _checkBoxValue,

                  onChanged: (t) {
                    setState(() {
                      _checkBoxValue = t!;
                    });
                  },
                ),

                const Text("MEMORY APP"),
              ],
            ),
          ),

          // SWITCH
          const SizedBox(height: 20),

          buildTitle("Switch"),

          buildCard(
            Row(
              children: <Widget>[
                Switch(
                  activeColor: Colors.deepPurple,

                  value: _switchValue1,

                  onChanged: (t) {
                    setState(() {
                      _switchValue1 = t;
                    });
                  },
                ),

                const Text("Multipart Ex"),
              ],
            ),
          ),

          // TEXTFIELD
          const SizedBox(height: 20),

          buildTitle("TextField"),

          buildCard(
            TextField(
              decoration: InputDecoration(
                hintText: "Enter Something",

                prefixIcon: const Icon(Icons.edit),

                filled: true,
                fillColor: Colors.grey.shade100,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),

                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // RANGE SLIDER
          const SizedBox(height: 20),

          buildTitle("Range Slider"),

          buildCard(
            Column(
              children: [
                Text(
                  "${ranges1.start.toStringAsFixed(0)} - ${ranges1.end.toStringAsFixed(0)}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                RangeSlider(
                  values: ranges1,

                  labels: labels1,

                  min: 10,
                  max: 150,

                  divisions: 10,

                  inactiveColor: Colors.grey,
                  activeColor: Colors.deepPurple,

                  onChanged: (RangeValues t) {
                    setState(() {
                      ranges1 = t;

                      labels1 = RangeLabels(
                        t.start.toStringAsFixed(0),
                        t.end.toStringAsFixed(0),
                      );
                    });
                  },
                ),
              ],
            ),
          ),

          // SLIDER
          const SizedBox(height: 20),

          buildTitle("Slider"),

          buildCard(
            Column(
              children: [
                Text(
                  _slideValue1.toStringAsFixed(0),

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Slider(
                  value: _slideValue1,

                  min: 0,
                  max: 100,

                  divisions: 10,

                  label: _slideValue1.toStringAsFixed(0),

                  inactiveColor: Colors.grey,
                  activeColor: Colors.deepPurple,

                  onChanged: (t) {
                    setState(() {
                      _slideValue1 = t;
                    });
                  },
                ),
              ],
            ),
          ),

          // STEPPER
          const SizedBox(height: 20),

          buildTitle("Stepper"),

          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),

                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),

            child: Stepper(
              currentStep: _step1,

              type: StepperType.vertical,

              elevation: 0,

              controlsBuilder: (context, details) {
                return Row(
                  children: [
                    ElevatedButton(
                      onPressed: details.onStepContinue,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,

                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: Text(_step1 == 2 ? "Finish" : "Next"),
                    ),

                    const SizedBox(width: 10),

                    if (_step1 != 0)
                      OutlinedButton(
                        onPressed: details.onStepCancel,

                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text("Back"),
                      ),
                  ],
                );
              },

              onStepContinue: () {
                setState(() {
                  if (_step1 < 2) {
                    _step1++;
                  }
                });
              },

              onStepCancel: () {
                setState(() {
                  if (_step1 > 0) {
                    _step1--;
                  }
                });
              },

              steps: [
                Step(
                  title: const Text(
                    "Account",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: const Text("Create your account"),

                  content: Column(
                    children: const [
                      TextField(
                        decoration: InputDecoration(
                          labelText: "Username",

                          border: OutlineInputBorder(),
                        ),
                      ),

                      SizedBox(height: 10),

                      TextField(
                        decoration: InputDecoration(
                          labelText: "Email",

                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),

                  isActive: _step1 >= 0,
                ),

                Step(
                  title: const Text(
                    "Profile",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: const Text("Personal information"),

                  content: const Text("Add your profile information here."),

                  state: _step1 > 1 ? StepState.complete : StepState.indexed,

                  isActive: _step1 >= 1,
                ),

                Step(
                  title: const Text(
                    "Finish",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: const Text("Complete setup"),

                  content: const Text("Your account setup is complete."),

                  isActive: _step1 >= 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTitle(String title) {
    return Text(
      title,

      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.deepPurple,
      ),
    );
  }

  Widget buildCard(Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),

            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),

      child: child,
    );
  }
}
