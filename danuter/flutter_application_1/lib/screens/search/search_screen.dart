 import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../widgets/food_card.dart';
import '../../widgets/category_chip.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _showFilters = false;
  
  RangeValues _priceRange = const RangeValues(0, 50);
  double _minRating = 0;
  String _sortBy = 'Popular';

  final List<String> _categories = [
    'All',
    'Burger',
    'Pizza',
    'Sushi',
    'Salad',
    'Dessert',
    'Drinks',
  ];

  final List<String> _recentSearches = [
    'Cheese Burger',
    'Pepperoni Pizza',
    'Chicken Wings',
    'Caesar Salad',
  ];

  final List<Map<String, dynamic>> _popularItems = [
    {
      'name': 'Classic Burger',
      'price': 8.99,
      'rating': 4.8,
      'image': FoodImages.classicBurger,
    },
    {
      'name': 'Margherita Pizza',
      'price': 11.99,
      'rating': 4.7,
      'image': FoodImages.margheritaPizza,
    },
    {
      'name': 'Salmon Sushi Set',
      'price': 18.99,
      'rating': 4.9,
      'image': FoodImages.sushiSet,
    },
    {
      'name': 'Greek Salad',
      'price': 9.99,
      'rating': 4.5,
      'image': FoodImages.greekSalad,
    },
    {
      'name': 'BBQ Chicken',
      'price': 14.99,
      'rating': 4.6,
      'image': FoodImages.grilledChicken,
    },
    {
      'name': 'Ice Cream Sundae',
      'price': 6.99,
      'rating': 4.8,
      'image': FoodImages.iceCream,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          if (_showFilters) _buildFilters(),
          Expanded(
            child: _searchQuery.isEmpty
                ? _buildInitialContent()
                : _buildSearchResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search food, restaurant...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.lightGrey,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: _showFilters ? AppColors.primaryOrange : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                Icons.tune,
                color: _showFilters ? Colors.white : Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Filter',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _priceRange = const RangeValues(0, 50);
                    _minRating = 0;
                    _sortBy = 'Popular';
                    _selectedCategory = 'All';
                  });
                },
                child: const Text(
                  'Reset',
                  style: TextStyle(color: AppColors.primaryOrange),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          
          // Categories
          const Text('Categories', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: CategoryChip(
                    label: _categories[index],
                    isSelected: _selectedCategory == _categories[index],
                    onTap: () {
                      setState(() {
                        _selectedCategory = _categories[index];
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          
          // Price Range
          const Text('Price Range', style: TextStyle(fontWeight: FontWeight.w600)),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 50,
            divisions: 10,
            activeColor: AppColors.primaryOrange,
            labels: RangeLabels(
              '\$${_priceRange.start.toInt()}',
              '\$${_priceRange.end.toInt()}',
            ),
            onChanged: (values) {
              setState(() {
                _priceRange = values;
              });
            },
          ),
          const SizedBox(height: 10),
          
          // Rating
          const Text('Minimum Rating', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Row(
            children: List.generate(5, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _minRating = index + 1.0;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: Icon(
                    index < _minRating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 30,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          
          // Sort By
          const Text('Sort By', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: ['Popular', 'Newest', 'Price: Low to High', 'Price: High to Low']
                .map((sort) {
              final isSelected = _sortBy == sort;
              return ChoiceChip(
                label: Text(sort),
                selected: isSelected,
                selectedColor: AppColors.primaryOrange,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
                onSelected: (selected) {
                  setState(() {
                    _sortBy = sort;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          
          ElevatedButton(
            onPressed: () {
              setState(() {
                _showFilters = false;
              });
            },
            child: const Text('Apply Filters'),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent Searches
          const Text(
            'Recent Searches',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _recentSearches.map((search) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _searchController.text = search;
                    _searchQuery = search;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.history, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(search),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          
          // Popular Items
          const Text(
            'Popular',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.72,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemCount: _popularItems.length,
            itemBuilder: (context, index) {
              final item = _popularItems[index];
              return FoodCard(
                name: item['name'],
                price: item['price'],
                rating: item['rating'],
                imageUrl: item['image'],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    final filteredItems = _popularItems.where((item) {
      return item['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    if (filteredItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 20),
            const Text(
              'No results found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Try searching for something else',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        final item = filteredItems[index];
        return FoodCard(
          name: item['name'],
          price: item['price'],
          rating: item['rating'],
          imageUrl: item['image'],
        );
      },
    );
  }
}
