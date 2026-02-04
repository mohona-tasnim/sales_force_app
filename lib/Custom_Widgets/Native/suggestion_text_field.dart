import 'package:flutter/material.dart';

import 'app_modules.dart';

class CustomSuggestionTextFormField extends StatefulWidget {
  final GlobalKey<FormState>? formKey;
  final String labelText;
  final bool withIcon;
  final IconData icon;
  final TextEditingController controller;
  final List<String> suggestions;
  final Function(String) onSuggestionSelected;

  const CustomSuggestionTextFormField({
    super.key,
    required this.formKey,
    required this.labelText,
    this.withIcon = false,
    this.icon = Icons.search,
    required this.controller,
    required this.suggestions,
    required this.onSuggestionSelected,
  });

  @override
  State<CustomSuggestionTextFormField> createState() =>
      _CustomSuggestionTextFormFieldState();
}

class _CustomSuggestionTextFormFieldState
    extends State<CustomSuggestionTextFormField> {
  final LayerLink layerLink = LayerLink();
  final FocusNode focusNode = FocusNode();
  OverlayEntry? overlayEntry;
  List<String> filteredSuggestions = [];

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        updateSuggestions();
        showOverlay();
      } else {
        removeOverlay();
      }
    });

    widget.controller.addListener(() {
      updateSuggestions();
      showOverlay();
    });
  }

  void updateSuggestions() {
    final input = widget.controller.text.toLowerCase();
    setState(() {
      filteredSuggestions = input.isEmpty
          ? widget.suggestions
          : widget.suggestions
              .where((item) => item.toLowerCase().contains(input))
              .toList();
    });
  }

  void showOverlay() {
    removeOverlay();
    // if (filteredSuggestions.isEmpty) return;
    final overlay = Overlay.of(context);
    overlayEntry = buildOverlayEntry();
    overlay.insert(overlayEntry!);
  }

  void removeOverlay() {
    overlayEntry?.remove();
    overlayEntry = null;
  }

  OverlayEntry buildOverlayEntry() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: layerLink,
          offset: Offset(0, size.height + 4),
          showWhenUnlinked: false,
          child: Material(
            elevation: 4,
            child: filteredSuggestions.isEmpty
                ? Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(8),
                    child: const Center(
                        child: Text("No match found from your suggestions!!",
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w500))),
                  )
                : Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      children: filteredSuggestions.map((suggestion) {
                        return ListTile(
                          title: Text(suggestion),
                          onTap: () {
                            widget.controller.text = suggestion;
                            widget.controller.selection =
                                TextSelection.fromPosition(
                              TextPosition(offset: suggestion.length),
                            );
                            removeOverlay();
                            focusNode.unfocus();

                            widget.onSuggestionSelected(suggestion);
                          },
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    removeOverlay();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: CompositedTransformTarget(
        link: layerLink,
        child: TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: widget.controller,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: "Search here",
            labelText: widget.labelText,
            prefixIcon:
                widget.withIcon ? Icon(widget.icon, color: appColor1) : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          ),
          validator: (value) {
            if (value!.isEmpty) {
              return "This field should not be empty!";
            } else {
              return null;
            }
          },
        ),
      ),
    );
  }
}
