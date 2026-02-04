import 'package:flutter/material.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/networkimage_with_placeholder.dart';
import '../../Custom_Widgets/Native/show_snackbar.dart';
import 'data_model.dart';

class AddingCartItem extends StatelessWidget {
  final AddedCartItem cartItem;
  final ValueChanged<AddedCartItem> onItemChanged;

  const AddingCartItem(
      {Key? key, required this.cartItem, required this.onItemChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          offset: const Offset(1, 1),
          spreadRadius: 4,
          blurRadius: 6,
          color: Colors.black.withOpacity(0.1),
        )
      ], color: Colors.white, borderRadius: BorderRadius.circular(5)),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Checkbox(
              activeColor: appColor1,
              value: cartItem.checked == 1 ? true : false,
              visualDensity: VisualDensity.compact,
              onChanged: (value) {
                onItemChanged(
                    cartItem.copyWith(checked: value == true ? 1 : 0));
              },
            ),
          ),
          NetworkImageWithPlaceholder(
              height: 70,
              width: 80,
              imageUrl: productImageUrl + cartItem.imageUrl),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      '৳${cartItem.originalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '৳${cartItem.discountPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Icon(Icons.remove, color: Colors.white)),
                      onTap: () {
                        if (cartItem.quantity > 1) {
                          onItemChanged(cartItem.copyWith(
                              quantity: cartItem.quantity - 1));
                        }
                      },
                    ),
                    Text(
                      cartItem.quantity.toString(),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    GestureDetector(
                      child: Container(
                        margin: const EdgeInsets.only(left: 8),
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(Icons.add, color: Colors.white),
                      ),
                      onTap: () {
                        if (cartItem.quantity >= 100) {
                          showCustomizedSnackBar(
                              context, "You can add only 100 item at a time!", isError: true);
                        } else {
                          onItemChanged(cartItem.copyWith(
                              quantity: cartItem.quantity + 1));
                        }
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
