// Widget to disaply a restaurant type chip
import 'package:flutter/material.dart';
import '../../../models/restaurant_type.dart';

class RestaurantTypeChip extends StatelessWidget {
  final RestaurantType type;

  const RestaurantTypeChip({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: type.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: type.color, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: type.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            _getDisplayName(type),
            style: TextStyle(
              color: type.color,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _getDisplayName(RestaurantType type) {
    switch (type) {
      case RestaurantType.streetfood:
        return 'Street Food';
      case RestaurantType.french:
        return 'French';
      case RestaurantType.italian:
        return 'Italian';
      case RestaurantType.mexican:
        return 'Mexican';
      case RestaurantType.khmer:
        return 'Khmer';
    }
  }
}
