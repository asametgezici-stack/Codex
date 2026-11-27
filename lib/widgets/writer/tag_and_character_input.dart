import 'package:flutter/material.dart';

class TagAndCharacterInput extends StatelessWidget {
  final TextEditingController controller;
  final List<String> items;
  final String hintText;
  final IconData icon;
  final VoidCallback onAdd;
  final Function(String) onDelete;
  final bool isTag;

  const TagAndCharacterInput({
    super.key,
    required this.controller,
    required this.items,
    required this.hintText,
    required this.icon,
    required this.onAdd,
    required this.onDelete,
    this.isTag = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hintText,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(icon),
              ),
              onSubmitted: (_) => onAdd(),
            ),
          ),
          const SizedBox(width: 12),
          IconButton.filled(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            style: IconButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                minimumSize: const Size(54, 54)),
          )
        ]),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: items
              .map((item) => Chip(
                    label: Text(isTag ? "#$item" : item),
                    onDeleted: () => onDelete(item),
                    backgroundColor: (isTag
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.primary)
                        .withOpacity(0.1),
                    labelStyle: TextStyle(
                        color: isTag
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.primary),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
