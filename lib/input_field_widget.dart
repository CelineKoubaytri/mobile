import 'package:flutter/material.dart';

// Reusable input field widget for entering numeric values
class InputFieldWidget extends StatelessWidget {
  final double inputValue;
  final ValueChanged<double> onChanged;
  final VoidCallback clearInput;

  const InputFieldWidget({
    super.key,
    required this.inputValue,
    required this.onChanged,
    required this.clearInput,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Enter Value",
          style: TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 18),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black54, offset: Offset(2, 6), blurRadius: 14)
            ],
          ),
          child: TextField(
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: Colors.white, fontSize: 20),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              suffixIcon: inputValue != 0
                  ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.orangeAccent),
                onPressed: clearInput,
              )
                  : null,
              hintText: "0",
              hintStyle:
              TextStyle(color: Colors.orangeAccent),
            ),
            onChanged: (value) {
              onChanged(double.tryParse(value) ?? 0);
            },
          ),
        ),
      ],
    );
  }
}
