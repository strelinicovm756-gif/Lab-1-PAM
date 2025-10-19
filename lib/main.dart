import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lab 1'),
      ),
      body: Center(child: Column(children: [TextInputWidget()])),
    );
  }
}

class TextInputWidget extends StatefulWidget {
  @override
  _TextInputWidgetState createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  String inputText = '';
  bool gradeInRadiani = true;
  double valoareInput = 0.0;
  double valoareConvertita = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Card(
              color: Colors.grey[100],
              child: Padding(
                padding: EdgeInsets.all(5),
                child: Switch(
                  value: gradeInRadiani,
                  activeColor: Colors.blue,
                  onChanged: (bool value) {
                    setState(() {
                      gradeInRadiani = value;
                      _recalculeaza();
                    });
                  },
                ),
              ),
            ),

            SizedBox(
              width: 320,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: TextField(
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      inputText = value;
                      _recalculeaza();
                    });
                  },
                  decoration: InputDecoration(
                    labelText: gradeInRadiani ? 'Grade' : 'Radiani',
                    labelStyle: TextStyle(
                      fontSize: 22,
                      color: gradeInRadiani ? Colors.blue : Colors.black45,
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    fillColor: Colors.grey[100],

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 20),


        Container(
          width: 200,
          padding: EdgeInsets.all(8),
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              Text(
                'Rezultat:',
                style: TextStyle(
                  fontSize: 18,
                  color: gradeInRadiani ? Colors.blue : Colors.black45,
                ),
              ),
              SizedBox(height: 2),

              Text(
                inputText.isEmpty
                    ? (gradeInRadiani ? '0.0000 rad' : '0.00°')
                    : (gradeInRadiani
                          ? '${valoareConvertita.toStringAsFixed(4)} rad'
                          : '${valoareConvertita.toStringAsFixed(2)}°'),
                style: TextStyle(
                  fontSize: 24,
                  color: gradeInRadiani ? Colors.blue : Colors.black45,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _recalculeaza() {
    if (inputText.isEmpty) {
      valoareInput = 0.0;
      valoareConvertita = 0.0;
      return;
    }

    valoareInput = double.parse(inputText);

    if (gradeInRadiani) {

      valoareConvertita = valoareInput * (math.pi / 180);
    } else {

      valoareConvertita = valoareInput * (180 / math.pi);
    }
  }
}
