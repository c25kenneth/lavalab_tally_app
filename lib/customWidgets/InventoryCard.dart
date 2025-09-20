import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class CartItemDropdown extends StatefulWidget {
  final String shirtName; 
  final String shirtColor; 
  final String shirtSize; 
  final String imageURL; 
  final int startingQuantity;
  final Function(int) onQuantityChanged; 

  const CartItemDropdown({
    super.key, 
    required this.shirtName, 
    required this.shirtColor, 
    required this.shirtSize, 
    required this.imageURL,
    required this.startingQuantity,
    required this.onQuantityChanged,
  });

  @override
  State<CartItemDropdown> createState() => _CartItemDropdownState();
}

class _CartItemDropdownState extends State<CartItemDropdown> {
  int quantity = 0;
  int stock = 0;
  bool isExpanded = false;
  int originalQuantity = 0;

  void increaseQty() {
    if (quantity < stock) {
      setState(() => quantity++);
    }
  }

  void decreaseQty() {
    if (quantity > 0) {
      setState(() => quantity--);
    }
  }

  void _onDropdownClosed() {
    if (quantity != originalQuantity) {
      widget.onQuantityChanged(quantity);
      originalQuantity = quantity; 
    }
  }

  @override
  void initState() {
    super.initState();
    quantity = widget.startingQuantity;
    originalQuantity = widget.startingQuantity;
    stock = widget.startingQuantity + 19;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Container(
                color: (widget.shirtColor != "White") ? Colors.grey[200] : Colors.black38,
                width: 40,
                height: 40,
                child: (widget.imageURL != "emptyImage") ? Image.network(widget.imageURL) : Icon(Ionicons.shirt_outline), 
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Text(
                "${widget.shirtName} – ${widget.shirtColor} / ${widget.shirtSize}",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),

            GestureDetector(
              onTap: () {
                if (isExpanded) {
                  _onDropdownClosed();
                }
                setState(() => isExpanded = !isExpanded);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "$quantity",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: decreaseQty,
                      ),
                      Text(
                        "$quantity",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: increaseQty,
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.all(5),
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
                    color: Colors.amber[200],
                    child: Text(
                      "$stock PCS",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.brown,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 250),
        ),
      ],
    );
  }
}