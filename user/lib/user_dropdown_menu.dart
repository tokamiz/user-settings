import 'package:flutter/material.dart';

class UserDropdownMenu extends StatelessWidget {
  const UserDropdownMenu({
    super.key,
    required this.menuItems,
    required this.selectedItem,
    required this.onChanged,
  });

  final List<String> menuItems;
  final String selectedItem;
  final void Function(String? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: DropdownButton<String>(
        value: selectedItem,
        itemHeight: 48,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        borderRadius: BorderRadius.circular(8),
        onChanged: onChanged,
        items: menuItems.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(children: [Text(value)]),
            ),
          );
        }).toList(),
      ),
    );
  }
}
