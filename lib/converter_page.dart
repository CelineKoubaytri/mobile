import 'package:flutter/material.dart';
import 'converter_logic.dart';
import 'dropdown_widget.dart';
import 'input_field_widget.dart';

class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  String category = "Weight"; // Default category
  String fromUnit = "Kilogram";
  String toUnit = "Gram";
  double inputValue = 0;
  String result = "";

  void calculate() {
    setState(() {
      result = ConverterLogic.convert(category, inputValue, fromUnit, toUnit)
          .toStringAsFixed(3);
    });
  }

  void clearInput() {
    setState(() {
      inputValue = 0;
      result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4B0082), Color(0xFF1E0038)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                Text(
                  "Welcome to Ahline\nUnit Converter",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.orangeAccent,
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    shadows: [
                      Shadow(
                        blurRadius: 10,
                        color: Colors.black87,
                        offset: Offset(3, 3),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Category Dropdown
                DropdownWidget(
                  label: "Select Category",
                  value: category,
                  icon: ConverterLogic.categoryIcons[category],
                  items: ConverterLogic.unitList.keys.toList(),
                  onChanged: (v) {
                    setState(() {
                      category = v!;
                      fromUnit = ConverterLogic.unitList[category]![0];
                      toUnit = ConverterLogic.unitList[category]!.length > 1
                          ? ConverterLogic.unitList[category]![1]
                          : ConverterLogic.unitList[category]![0];
                      result = "";
                      inputValue = 0;
                    });
                  },
                ),

                const SizedBox(height: 32),
                InputFieldWidget(
                  inputValue: inputValue,
                  onChanged: (val) => setState(() => inputValue = val),
                  clearInput: clearInput,
                ),

                const SizedBox(height: 32),
                DropdownWidget(
                  label: "From Unit",
                  value: fromUnit,
                  items: ConverterLogic.unitList[category]!,
                  onChanged: (v) {
                    setState(() {
                      fromUnit = v!;
                      result = "";
                    });
                  },
                ),

                const SizedBox(height: 32),
                DropdownWidget(
                  label: "To Unit",
                  value: toUnit,
                  items: ConverterLogic.unitList[category]!,
                  onChanged: (v) {
                    setState(() {
                      toUnit = v!;
                      result = "";
                    });
                  },
                ),

                const SizedBox(height: 48),
                ElevatedButton.icon(
                  icon: const Icon(Icons.swap_horiz, color: Colors.deepPurple),
                  label: const Text(
                    "Convert",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(36),
                    ),
                    elevation: 12,
                    shadowColor: Colors.orangeAccent
                  ),
                  onPressed: calculate,
                ),

                const SizedBox(height: 60),
                // Result Text
                Text(
                  result.isEmpty ? "Result shows here" : result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.orangeAccent,
                    fontSize: 44,
                    fontWeight: FontWeight.w900,
                    shadows: [
                      Shadow(
                        blurRadius: 14,
                        color: Colors.black87,
                        offset: Offset(3, 3),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
