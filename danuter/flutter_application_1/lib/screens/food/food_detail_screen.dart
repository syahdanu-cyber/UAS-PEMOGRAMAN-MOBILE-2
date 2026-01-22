import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../utils/constants.dart';

class FoodDetailScreen extends StatefulWidget {
  final String foodName;
  final double price;
  final double rating;
  final String restaurant;
  final String? description;
  final String imageUrl;

  const FoodDetailScreen({
    super.key,
    required this.foodName,
    required this.price,
    required this.rating,
    required this.restaurant,
    this.description,
    this.imageUrl = '',
  });

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen>
    with SingleTickerProviderStateMixin {
  int _quantity = 1;
  final List<String> _selectedExtras = [];
  String _selectedSize = 'Medium';
  // ignore: unused_field
  final TextEditingController _notesController = TextEditingController();
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  final List<Map<String, dynamic>> _extras = [
    {'name': 'Extra Cheese', 'price': 1.50},
    {'name': 'Bacon', 'price': 2.00},
    {'name': 'Jalapeños', 'price': 0.75},
    {'name': 'Mushrooms', 'price': 1.00},
    {'name': 'Onions', 'price': 0.50},
    {'name': 'Pickles', 'price': 0.50},
  ];

  final List<Map<String, dynamic>> _sizes = [
    {'name': 'Small', 'price': -1.00},
    {'name': 'Medium', 'price': 0.00},
    {'name': 'Large', 'price': 2.00},
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double get _totalPrice {
    double total = widget.price;
    
    // Add size price
    final sizeItem = _sizes.firstWhere((s) => s['name'] == _selectedSize);
    total += sizeItem['price'];
    
    // Add extras price
    for (var extra in _selectedExtras) {
      final extraItem = _extras.firstWhere((e) => e['name'] == extra);
      total += extraItem['price'];
    }
    
    return total * _quantity;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFoodInfo(),
                  const SizedBox(height: 25),
                  _buildSizeSelection(),
                  const SizedBox(height: 25),
                  _buildExtrasSelection(),
                  const SizedBox(height: 25),
                  _buildNotesSection(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomBar(),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      backgroundColor: AppColors.primaryOrange,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.black),
              onPressed: () {},
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: widget.imageUrl.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: widget.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.lightOrange,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.lightOrange,
                  child: const Icon(
                    Icons.lunch_dining,
                    size: 100,
                    color: AppColors.primaryOrange,
                  ),
                ),
              )
            : Container(
                color: AppColors.lightOrange,
                child: const Center(
                  child: Icon(
                    Icons.lunch_dining,
                    size: 100,
                    color: AppColors.primaryOrange,
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildFoodInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                widget.foodName,
                style: AppTextStyles.heading2,
              ),
            ),
            Text(
              '\$${widget.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryOrange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 20),
            const SizedBox(width: 4),
            Text(
              widget.rating.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(' (125 reviews)'),
            const SizedBox(width: 15),
            Icon(Icons.restaurant, color: Colors.grey[600], size: 18),
            const SizedBox(width: 4),
            Text(
              widget.restaurant,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Text(
          widget.description ?? 'Delicious food made with fresh ingredients and lots of love. Perfect for any meal of the day.',
          style: TextStyle(
            color: Colors.grey[600],
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSizeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose Size',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: _sizes.map((size) {
            final isSelected = _selectedSize == size['name'];
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSize = size['name'];
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryOrange : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: isSelected ? AppColors.primaryOrange : Colors.grey[300]!,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        size['name'],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        size['price'] == 0 
                            ? 'Standard' 
                            : (size['price'] > 0 ? '+\$${size['price'].toStringAsFixed(2)}' : '-\$${(-size['price']).toStringAsFixed(2)}'),
                        style: TextStyle(
                          color: isSelected ? Colors.white70 : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildExtrasSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Add Extras',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _extras.map((extra) {
            final isSelected = _selectedExtras.contains(extra['name']);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedExtras.remove(extra['name']);
                  } else {
                    _selectedExtras.add(extra['name']);
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryOrange : Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected ? AppColors.primaryOrange : Colors.grey[300]!,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected)
                      const Padding(
                        padding: EdgeInsets.only(right: 5),
                        child: Icon(Icons.check, color: Colors.white, size: 16),
                      ),
                    Text(
                      '${extra['name']} (+\$${extra['price'].toStringAsFixed(2)})',
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Special Instructions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _notesController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Add notes (e.g., no onions, extra sauce...)',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(
                color: AppColors.primaryOrange,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (_quantity > 1) {
                      setState(() {
                        _quantity--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove),
                ),
                Text(
                  _quantity.toString(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _quantity++;
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: ElevatedButton(
                onPressed: () async {
                  _animController.forward();
                  await Future.delayed(const Duration(milliseconds: 150));
                  _animController.reverse();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.white),
                            const SizedBox(width: 10),
                            const Text('Added to cart!'),
                          ],
                        ),
                        backgroundColor: AppColors.green,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        margin: const EdgeInsets.all(20),
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  'Add to Cart - \$${_totalPrice.toStringAsFixed(2)}',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
