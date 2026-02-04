import 'package:flutter/material.dart';

class CustomizedRadioTextButton extends StatelessWidget {
  final String selectedOption;
  final List buttonOptions;
  final Function(String) onOptionSelected;
  const CustomizedRadioTextButton(
      {super.key,
      required this.selectedOption,
      required this.buttonOptions,
      required this.onOptionSelected});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: buttonOptions.map((option) {
          final isSelected = selectedOption == option;

          return GestureDetector(
            onTap: () => onOptionSelected(option),
            child: Row(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    isSelected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    key: ValueKey<bool>(isSelected),
                    color: isSelected ? Colors.blue : Colors.grey,
                  ),
                ),
                const SizedBox(width: 6),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.blue : Colors.black87,
                  ),
                  child: Text(option),
                ),
                const SizedBox(width: 20),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class CustomRadioContainerButton extends StatelessWidget {
  final String selectedOption;
  final List buttonOptions;
  final Function(String) onOptionSelected;
  const CustomRadioContainerButton(
      {super.key,
      required this.selectedOption,
      required this.buttonOptions,
      required this.onOptionSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: buttonOptions.map((option) {
        final bool isSelected = selectedOption == option;

        return GestureDetector(
          onTap: () => onOptionSelected(option),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue.shade50 : Colors.white,
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey.shade300,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: isSelected ? Colors.blue : Colors.grey,
                ),
                const SizedBox(width: 12),
                Text(
                  option,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.blue.shade800 : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
