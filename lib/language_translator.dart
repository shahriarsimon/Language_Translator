import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class LanguageTranslator extends StatefulWidget {
  LanguageTranslator({super.key});

  @override
  State<LanguageTranslator> createState() => _LanguageTranslatorState();
}

class _LanguageTranslatorState extends State<LanguageTranslator> {
  var languages = {
    'English': 'en',
    'Bangla': 'bn',
    'Hindi': 'hi',
    'French': 'fr',
  };

  String originalLanguage = 'From';
  String destinationLanguage = 'To';
  String output = '';
  TextEditingController languageController = TextEditingController();

  final translator = GoogleTranslator();

  Future<void> translateText() async {
    if (originalLanguage == 'From' || destinationLanguage == 'To') {
      setState(() {
        output = 'Please select both languages';
      });
      return;
    }

    if (languageController.text.trim().isEmpty) {
      setState(() {
        output = 'Enter some text first';
      });
      return;
    }

    try {
      var translation = await translator.translate(
        languageController.text,
        from: languages[originalLanguage]!,
        to: languages[destinationLanguage]!,
      );

      setState(() {
        output = translation.text;
      });
    } catch (e) {
      setState(() {
        output = 'Translation failed: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff10223f),
      appBar: AppBar(
        backgroundColor: Color(0xff10223d),
        title: Text(
          'Language Translator',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DropdownButton(
                  hint: Text(
                    originalLanguage,
                    style: TextStyle(color: Colors.white),
                  ),
                  dropdownColor: Colors.white,
                  icon: Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  items: languages.keys.map((key) {
                    return DropdownMenuItem(
                      value: key,
                      child: Text(key),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      originalLanguage = value.toString();
                    });
                  },
                ),
                SizedBox(width: 40),
                Icon(Icons.arrow_forward, color: Colors.white, size: 30),
                SizedBox(width: 40),
                DropdownButton(
                  hint: Text(
                    destinationLanguage,
                    style: TextStyle(color: Colors.white),
                  ),
                  dropdownColor: Colors.white,
                  icon: Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  items: languages.keys.map((key) {
                    return DropdownMenuItem(
                      value: key,
                      child: Text(key),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      destinationLanguage = value.toString();
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 40),
            TextField(
              controller: languageController,
              maxLines: 4,
              style: TextStyle(color: Colors.white),
              cursorColor: Colors.white,
              decoration: InputDecoration(
                labelText: 'Enter text...',
                labelStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: translateText,
              child: Text(
                'Translate',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white54),
              ),
              child: Text(
                output,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
