import 'package:flutter/material.dart';
import 'package:todo_list_app_final/models/coffe.dart';

class CoffeeTile extends StatelessWidget {
  final Coffee coffee;
  final void Function()? onPressed;
  final Icon? icon;

  const CoffeeTile({
    super.key,
    required this.coffee,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Image.asset(
          coffee.imagePath,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
        title: Text(coffee.name),
        subtitle: Text('\$${coffee.price}'),
        trailing: IconButton(
          icon: icon ?? const Icon(Icons.add),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
