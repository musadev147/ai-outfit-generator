import 'package:bal2de_app/features/product_details/presentation/product_details_screen.dart';
import 'package:flutter/material.dart';


class OutfitAll extends StatelessWidget {
  final Function(int) onChanged;
  final List<String> outfits;

  const OutfitAll({super.key, required this.onChanged, required this.outfits});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: outfits.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              onChanged(index);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsScreen(
                  ),
                ),
              );
            },

            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              width: 60,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(
                outfits[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}



