import 'package:flutter/material.dart';
import 'package:todo_list_app_final/models/coffe.dart';

class CoffeeShop extends ChangeNotifier {
  final List<Coffee> _shop = [
    //cf den
    Coffee(name: ' cf đen', price: '30', imagePath: "lib/images/black.png"),
    //latte
    Coffee(name: 'Latte ', price: '30', imagePath: "lib/images/latte.png"),

    // espresso
    Coffee(
      name: ' Espresso',
      price: '30',
      imagePath: "lib/images/espresso.jpg",
    ),

    //iced coffee
    Coffee(
      name: ' ice coffee',
      price: '30',
      imagePath: "lib/images/ice_coffe.jpg",
    ),
  ];
  //user cart
  List<Coffee> _userCart = [];

  //get coffee list
  List<Coffee> get coffeeShop => _shop;

  //get user cart
  List<Coffee> get userCart => _userCart;

  //add item yo cart
  void addItemToCart(Coffee coffe) {
    _userCart.add(coffe);
    notifyListeners();
  }

  //remove item from cart
  void removeItemFromCart(Coffee coffe) {
    _userCart.remove(coffe);
    notifyListeners();
  }

  //clear cart
  void clearCart() {
    _userCart.clear();
    notifyListeners();
  }
}
