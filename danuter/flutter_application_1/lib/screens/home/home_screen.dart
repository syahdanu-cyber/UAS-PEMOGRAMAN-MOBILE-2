import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../utils/page_transitions.dart';
import '../../widgets/food_card.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/restaurant_card.dart';
import '../restaurant/restaurant_detail_screen.dart';
import '../food/food_detail_screen.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';
import '../search/search_screen.dart';
import '../order/order_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Burger',
    'Pizza',
    'Sushi',
    'Salad',
    'Dessert',
    'Drinks',
  ];

  final List<Map<String, dynamic>> _popularFoods = [
    {
      'name': 'Cheese Burger',
      'price': 8.99,
      'rating': 4.8,
      'image': FoodImages.cheeseBurger,
      'restaurant': 'Burger King',
      'category': 'Burger',
    },
    {
      'name': 'Pepperoni Pizza',
      'price': 12.99,
      'rating': 4.7,
      'image': FoodImages.pepperoniPizza,
      'restaurant': 'Pizza Hut',
      'category': 'Pizza',
    },
    {
      'name': 'Salmon Sushi',
      'price': 15.99,
      'rating': 4.9,
      'image': FoodImages.salmonSushi,
      'restaurant': 'Sushi Go',
      'category': 'Sushi',
    },
    {
      'name': 'Caesar Salad',
      'price': 9.99,
      'rating': 4.5,
      'image': FoodImages.caesarSalad,
      'restaurant': 'Salad Bar',
      'category': 'Salad',
    },
    {
      'name': 'Fried Chicken',
      'price': 10.99,
      'rating': 4.6,
      'image': FoodImages.friedChicken,
      'restaurant': 'KFC Express',
      'category': 'Burger',
    },
    {
      'name': 'Chocolate Cake',
      'price': 6.99,
      'rating': 4.9,
      'image': FoodImages.cake,
      'restaurant': 'Sweet Corner',
      'category': 'Dessert',
    },
    {
      'name': 'Fresh Juice',
      'price': 4.99,
      'rating': 4.7,
      'image': FoodImages.juice,
      'restaurant': 'Juice Bar',
      'category': 'Drinks',
    },
    {
      'name': 'Double Burger',
      'price': 11.99,
      'rating': 4.9,
      'image': FoodImages.doubleBurger,
      'restaurant': 'Burger King',
      'category': 'Burger',
    },
  ];

  List<Map<String, dynamic>> get _filteredFoods {
    if (_selectedCategory == 'All') {
      return _popularFoods;
    }
    return _popularFoods
        .where((food) => food['category'] == _selectedCategory)
        .toList();
  }

  final List<Map<String, dynamic>> _restaurants = [
    {
      'name': 'Food Order Restaurant',
      'rating': 4.8,
      'reviews': 256,
      'deliveryTime': '20-30 min',
      'deliveryFee': 'Free',
      'image': FoodImages.restaurant1,
    },
    {
      'name': 'American Fine Restaurant',
      'rating': 4.6,
      'reviews': 189,
      'deliveryTime': '25-35 min',
      'deliveryFee': '\$2.00',
      'image': FoodImages.restaurant2,
    },
    {
      'name': 'Classic Burger House',
      'rating': 4.7,
      'reviews': 312,
      'deliveryTime': '15-25 min',
      'deliveryFee': '\$1.50',
      'image': FoodImages.restaurant3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getBody(),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _getBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return const OrderHistoryScreen();
      case 2:
        return const CartScreen();
      case 3:
        return const ProfileScreen();
      default:
        return _buildHomeContent();
    }
  }

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 25),
              _buildPromoBanner(),
              const SizedBox(height: 25),
              _buildCategories(),
              const SizedBox(height: 25),
              _buildSectionHeader('Popular', 'See all'),
              const SizedBox(height: 15),
              _buildPopularFoods(),
              const SizedBox(height: 25),
              _buildSectionHeader('Near you', 'See all'),
              const SizedBox(height: 15),
              _buildNearbyRestaurants(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Deliver to',
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.location_on, color: AppColors.primaryOrange, size: 20),
                const SizedBox(width: 5),
                const Text(
                  'Home - 123 Street',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                const Icon(Icons.shopping_bag_outlined, size: 28),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryOrange,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        '3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          FadeScalePageRoute(page: const SearchScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 10),
            Text(
              'Search food, restaurant...',
              style: TextStyle(color: Colors.grey[500], fontSize: 16),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.tune, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      height: 150,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryOrange, AppColors.darkOrange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '50% OFF',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'The Breakfast',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Start your day right',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.fastfood,
            color: Colors.white,
            size: 80,
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: CategoryChip(
              label: category,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.heading3,
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              FadeScalePageRoute(page: const SearchScreen()),
            );
          },
          child: Text(
            actionText,
            style: const TextStyle(color: AppColors.primaryOrange),
          ),
        ),
      ],
    );
  }

  Widget _buildPopularFoods() {
    final foods = _filteredFoods;
    if (foods.isEmpty) {
      return Container(
        height: 150,
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.restaurant, size: 50, color: Colors.grey[300]),
              const SizedBox(height: 10),
              Text(
                'No food found in this category',
                style: TextStyle(color: Colors.grey[500]),
              ),
            ],
          ),
        ),
      );
    }
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 400 + (index * 100)),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(30 * (1 - value), 0),
                  child: child,
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 15),
              child: FoodCard(
                name: food['name'],
                price: food['price'],
                rating: food['rating'],
                imageUrl: food['image'],
                onTap: () {
                  Navigator.push(
                    context,
                    SlideUpPageRoute(
                      page: FoodDetailScreen(
                        foodName: food['name'],
                        price: food['price'],
                        rating: food['rating'],
                        restaurant: food['restaurant'],
                        imageUrl: food['image'],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildNearbyRestaurants() {
    return Column(
      children: _restaurants.asMap().entries.map((entry) {
        final index = entry.key;
        final restaurant = entry.value;
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 500 + (index * 150)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 30 * (1 - value)),
                child: child,
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: RestaurantCard(
              name: restaurant['name'],
              rating: restaurant['rating'],
              reviews: restaurant['reviews'],
              deliveryTime: restaurant['deliveryTime'],
              deliveryFee: restaurant['deliveryFee'],
              imageUrl: restaurant['image'],
              onTap: () {
                Navigator.push(
                  context,
                  SlidePageRoute(
                    page: RestaurantDetailScreen(
                      name: restaurant['name'],
                      rating: restaurant['rating'],
                      deliveryTime: restaurant['deliveryTime'],
                      imageUrl: restaurant['image'],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryOrange,
        unselectedItemColor: Colors.grey,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
