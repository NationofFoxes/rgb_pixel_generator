import 'package:flutter/material.dart';
import 'widgets/triangle_pixel.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

void main() {
  runApp(const RgbPixelGeneratorApp());
}

class RgbPixelGeneratorApp extends StatelessWidget {
  const RgbPixelGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RGB Pixel Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const RgbHomeScreen(),
    );
  }
}

class RgbHomeScreen extends StatefulWidget {
  const RgbHomeScreen({super.key});

  @override
  State<RgbHomeScreen> createState() => _RgbHomeScreenState();
}

class _RgbHomeScreenState extends State<RgbHomeScreen> {
  final TextEditingController _hexController = TextEditingController();

  Color selectedColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- HEX INPUT FIELD ---
              TextField(
                controller: _hexController,
                decoration: InputDecoration(
                  hintText: "#RRGGBB",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                style: const TextStyle(color: Colors.white),
                onChanged: (value) {
                  final parsed = _parseHex(value);
                  if (parsed != null) {
                    setState(() {
                      selectedColor = parsed;
                    });
                  }
                },
              ),

              const SizedBox(height: 40),

              //  --- COLOR PICKER ---
              ElevatedButton(
                onPressed: _openColorPicker,
                child: const Text("Choose Color"),
              ),
              SizedBox(height: 20),

              // --- RGB CIRCLES ---
              TrianglePixel(
                redScale: selectedColor.red / 255,
                greenScale: selectedColor.green / 255,
                blueScale: selectedColor.blue / 255,
                maxRadius: 60,
                showBorder: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Converts "#AABBCC" → Color
  Color? _parseHex(String input) {
    String hex = input.replaceAll("#", "").trim();

    if (hex.length != 6) return null;

    try {
      return Color(int.parse("FF$hex", radix: 16));
    } catch (_) {
      return null;
    }
  }

  void _openColorPicker() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          title: const Text(
            "Pick a color",
            style: TextStyle(color: Colors.white),
          ),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: selectedColor,
              onColorChanged: (color) {
                setState(() => selectedColor = color);
              },
              enableAlpha: false,
              hexInputBar: true,
              portraitOnly: true,
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Close"),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }
}
