import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryOrange = Color(0xFFFF6B35);
  static const Color lightOrange = Color(0xFFFFE8E0);
  static const Color darkOrange = Color(0xFFE55A2B);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color darkGrey = Color(0xFF616161);
  static const Color yellow = Color(0xFFFFD700);
  static const Color green = Color(0xFF4CAF50);
  static const Color red = Color(0xFFE53935);
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 14,
    color: AppColors.darkGrey,
  );

  static const TextStyle smallText = TextStyle(
    fontSize: 12,
    color: AppColors.grey,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle priceText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryOrange,
  );
}

// Food Images - High Quality URLs
class FoodImages {
  // Burgers
  static const String cheeseBurger = 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500';
  static const String classicBurger = 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=500';
  static const String doubleBurger = 'https://images.unsplash.com/photo-1553979459-d2229ba7433b?w=500';
  static const String chickenBurger = 'https://images.unsplash.com/photo-1525164286253-04e68b9d94c6?w=500';
  static const String veggieBurger = 'https://images.unsplash.com/photo-1520072959219-c595dc870360?w=500';
  
  // Pizza
  static const String pepperoniPizza = 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500';
  static const String margheritaPizza = 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500';
  static const String veggiePizza = 'https://images.unsplash.com/photo-1511689660979-10d2b1aada49?w=500';
  static const String bbqChickenPizza = 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500';
  
  // Sushi
  static const String salmonSushi = 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=500';
  static const String sushiSet = 'https://images.unsplash.com/photo-1553621042-f6e147245754?w=500';
  static const String sushiRoll = 'https://images.unsplash.com/photo-1617196034796-73dfa7b1fd56?w=500';
  
  // Salad
  static const String caesarSalad = 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=500';
  static const String greekSalad = 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=500';
  static const String freshSalad = 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500';
  
  // Chicken
  static const String friedChicken = 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=500';
  static const String grilledChicken = 'https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=500';
  static const String chickenWings = 'https://images.unsplash.com/photo-1527477396000-e27163b481c2?w=500';
  
  // Desserts
  static const String iceCream = 'https://images.unsplash.com/photo-1497034825429-c343d7c6a68a?w=500';
  static const String cake = 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=500';
  static const String donut = 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500';
  
  // Drinks
  static const String coffee = 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500';
  static const String smoothie = 'https://images.unsplash.com/photo-1505252585461-04db1eb84625?w=500';
  static const String juice = 'https://images.unsplash.com/photo-1534353473418-4cfa6c56fd38?w=500';
  
  // Other Foods
  static const String pasta = 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=500';
  static const String fries = 'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=500';
  static const String tacos = 'https://images.unsplash.com/photo-1551504734-5ee1c4a1479b?w=500';
  static const String ramen = 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=500';
  static const String steak = 'https://images.unsplash.com/photo-1600891964092-4316c288032e?w=500';
  
  // Restaurant Images
  static const String restaurant1 = 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=500';
  static const String restaurant2 = 'https://images.unsplash.com/photo-1552566626-52f8b828add9?w=500';
  static const String restaurant3 = 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=500';
  static const String restaurant4 = 'https://images.unsplash.com/photo-1537047902294-62a40c20a6ae?w=500';
}
