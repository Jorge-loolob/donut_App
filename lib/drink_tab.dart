// lib/drink_tab.dart
import 'package:flutter/material.dart';
import 'package:donuuas/donut_tile.dart';
import 'package:provider/provider.dart';
import 'package:donuuas/models/cart_model.dart';
import 'package:donuuas/donut_details_page.dart';

class DrinkTab extends StatelessWidget {
  const DrinkTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartModel>(
      builder: (context, value, child) {
        // Filtrar solo las bebidas
        final List drinkItems = value.shopItems
            .cast<List<dynamic>>()
            .where((item) => !(item[4] as bool))
            .toList();

        return LayoutBuilder(
          builder: (context, constraints) {
            double screenWidth = constraints.maxWidth;
            int crossAxisCount;

            if (screenWidth > 1200) {
              crossAxisCount = 4;
            } else if (screenWidth > 800) {
              crossAxisCount = 3;
            } else if (screenWidth > 500) {
              crossAxisCount = 2;
            } else {
              crossAxisCount = 1;
            }

            double childAspectRatio;
            if (crossAxisCount == 1) {
              childAspectRatio = 1 / 1.2;
            } else if (crossAxisCount == 2) {
              childAspectRatio = 1 / 1.5;
            } else {
              childAspectRatio = 1 / 1.4;
            }

            return GridView.builder(
              itemCount: drinkItems.length,
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: childAspectRatio,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return DonutTile(
                  donutFlavor: drinkItems[index][0],
                  donutPrice: drinkItems[index][1],
                  donutColor: drinkItems[index][2] as MaterialColor,
                  imageName: drinkItems[index][3],
                  onPressed: () {
                    int originalIndex = value.shopItems
                        .indexWhere((item) => item[0] == drinkItems[index][0]);
                    Provider.of<CartModel>(context, listen: false)
                        .addItemToCart(originalIndex);
                  },
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DonutDetailsPage(
                          donutFlavor: drinkItems[index][0],
                          donutPrice: drinkItems[index][1],
                          donutColor: drinkItems[index][2] as MaterialColor,
                          imageName: drinkItems[index][3],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
