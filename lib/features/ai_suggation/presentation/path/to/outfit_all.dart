import 'package:flutter/material.dart';

class OutfitAll extends StatelessWidget {
  final Function(int) onChanged;

  const OutfitAll({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Colors.grey,
      child: const Center(child: Text("OutfitAll Widget")),
    );
  }
}
