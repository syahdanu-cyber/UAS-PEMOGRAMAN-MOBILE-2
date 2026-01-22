import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/constants.dart';
import '../../utils/page_transitions.dart';
import '../../widgets/food_card.dart';
import '../food/food_detail_screen.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final String name;
  final double rating;
  final String deliveryTime;
  final String imageUrl;

  const RestaurantDetailScreen({
    super.key,
    required this.name,
    required this.rating,
    required this.deliveryTime,
    this.imageUrl = '',
  });

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isFavorite = false;
  int _currentTabIndex = 0;

  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Classic Burger',
      'price': 8.99,
      'rating': 4.8,
      'description': 'Beef patty with cheese, lettuce, and special sauce',
      'image': FoodImages.classicBurger,
    },
    {
      'name': 'Double Cheese Burger',
      'price': 11.99,
      'rating': 4.9,
      'description': 'Double beef patty with extra cheese',
      'image': FoodImages.doubleBurger,
    },
    {
      'name': 'Chicken Burger',
      'price': 9.99,
      'rating': 4.7,
      'description': 'Crispy chicken with mayo and lettuce',
      'image': FoodImages.chickenBurger,
    },
    {
      'name': 'Veggie Burger',
      'price': 7.99,
      'rating': 4.5,
      'description': 'Plant-based patty with fresh vegetables',
      'image': FoodImages.veggieBurger,
    },
    {
      'name': 'French Fries',
      'price': 3.99,
      'rating': 4.6,
      'description': 'Crispy golden fries with salt',
      'image': FoodImages.fries,
    },
    {
      'name': 'Chicken Wings',
      'price': 6.99,
      'rating': 4.4,
      'description': 'Crispy battered chicken wings',
      'image': FoodImages.chickenWings,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _currentTabIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(child: _buildRestaurantInfo()),
          SliverToBoxAdapter(child: _buildTabBar()),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: _buildTabContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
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
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : Colors.black,
              ),
              onPressed: () {
                setState(() {
                  _isFavorite = !_isFavorite;
                });
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.share, color: Colors.black),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Sharing ${widget.name}...'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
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
                    Icons.restaurant,
                    size: 80,
                    color: AppColors.primaryOrange,
                  ),
                ),
              )
            : Container(
                color: AppColors.lightOrange,
                child: const Center(
                  child: Icon(
                    Icons.restaurant,
                    size: 80,
                    color: AppColors.primaryOrange,
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildRestaurantInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(widget.name, style: AppTextStyles.heading2)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Open',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text(
                widget.rating.toString(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text(' (256 reviews)'),
              const SizedBox(width: 20),
              Icon(Icons.access_time, color: Colors.grey[600], size: 18),
              const SizedBox(width: 4),
              Text(widget.deliveryTime),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _buildInfoChip(Icons.delivery_dining, 'Free Delivery'),
              const SizedBox(width: 10),
              _buildInfoChip(Icons.timer, '10-15 min'),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: AppColors.primaryOrange,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  '123 Main Street, City Name, State 12345',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.lightOrange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primaryOrange, size: 18),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.primaryOrange,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: AppColors.primaryOrange,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.primaryOrange,
        tabs: const [
          Tab(text: 'Menu'),
          Tab(text: 'Reviews'),
          Tab(text: 'Info'),
          Tab(text: 'Gallery'),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_currentTabIndex) {
      case 0:
        return _buildMenuGrid();
      case 1:
        return _buildReviewsContent();
      case 2:
        return _buildInfoContent();
      case 3:
        return _buildGalleryContent();
      default:
        return _buildMenuGrid();
    }
  }

  Widget _buildMenuGrid() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      delegate: SliverChildBuilderDelegate((context, index) {
        final item = _menuItems[index];
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 400 + (index * 80)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.scale(scale: 0.8 + (0.2 * value), child: child),
            );
          },
          child: FoodCard(
            name: item['name'],
            price: item['price'],
            rating: item['rating'],
            imageUrl: item['image'],
            onTap: () {
              Navigator.push(
                context,
                SlideUpPageRoute(
                  page: FoodDetailScreen(
                    foodName: item['name'],
                    price: item['price'],
                    rating: item['rating'],
                    restaurant: widget.name,
                    description: item['description'],
                    imageUrl: item['image'],
                  ),
                ),
              );
            },
          ),
        );
      }, childCount: _menuItems.length),
    );
  }

  Widget _buildReviewsContent() {
    final reviews = [
      {
        'name': 'John Doe',
        'rating': 5,
        'date': '2 days ago',
        'comment':
            'Amazing food! The burger was perfectly cooked and the fries were crispy. Will definitely order again!',
        'avatar': 'J',
      },
      {
        'name': 'Jane Smith',
        'rating': 4,
        'date': '1 week ago',
        'comment':
            'Great taste and quick delivery. Only minor issue was the packaging could be better.',
        'avatar': 'J',
      },
      {
        'name': 'Mike Johnson',
        'rating': 5,
        'date': '2 weeks ago',
        'comment':
            'Best burgers in town! The double cheese burger is incredible. Highly recommend!',
        'avatar': 'M',
      },
      {
        'name': 'Sarah Williams',
        'rating': 4,
        'date': '3 weeks ago',
        'comment':
            'Good portions and reasonable prices. The chicken wings are my favorite.',
        'avatar': 'S',
      },
      {
        'name': 'David Brown',
        'rating': 5,
        'date': '1 month ago',
        'comment':
            'Consistently good quality. Never had a bad experience ordering from here.',
        'avatar': 'D',
      },
    ];

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        if (index == 0) {
          return _buildReviewSummary();
        }
        final review = reviews[index - 1];
        return _buildReviewCard(review);
      }, childCount: reviews.length + 1),
    );
  }

  Widget _buildReviewSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 15),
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
      child: Row(
        children: [
          Column(
            children: [
              Text(
                widget.rating.toString(),
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryOrange,
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < widget.rating.floor()
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Text('256 reviews', style: TextStyle(color: Colors.grey[600])),
            ],
          ),
          const SizedBox(width: 30),
          Expanded(
            child: Column(
              children: [
                _buildRatingBar('5', 0.7),
                _buildRatingBar('4', 0.2),
                _buildRatingBar('3', 0.06),
                _buildRatingBar('2', 0.03),
                _buildRatingBar('1', 0.01),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBar(String label, double percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: percentage,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
                minHeight: 8,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '${(percentage * 100).toInt()}%',
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.lightOrange,
                child: Text(
                  review['avatar'],
                  style: const TextStyle(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      review['date'],
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < review['rating'] ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(review['comment'], style: TextStyle(color: Colors.grey[700])),
        ],
      ),
    );
  }

  Widget _buildInfoContent() {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          _buildInfoCard(
            icon: Icons.access_time,
            title: 'Opening Hours',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHoursRow('Monday - Friday', '09:00 AM - 10:00 PM'),
                _buildHoursRow('Saturday', '10:00 AM - 11:00 PM'),
                _buildHoursRow('Sunday', '10:00 AM - 09:00 PM'),
              ],
            ),
          ),
          const SizedBox(height: 15),
          _buildInfoCard(
            icon: Icons.location_on,
            title: 'Location',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '123 Main Street, City Name, State 12345',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 10),
                // Map Preview with Static Map Image
                GestureDetector(
                  onTap: () => _openMapsNavigation(),
                  child: Container(
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          // Static Map Image from OpenStreetMap
                          CachedNetworkImage(
                            imageUrl:
                                'https://staticmap.openstreetmap.de/staticmap.php?center=-6.2088,106.8456&zoom=15&size=600x300&maptype=mapnik&markers=-6.2088,106.8456,lightblue',
                            width: double.infinity,
                            height: 180,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: Colors.grey[200],
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.primaryOrange,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: Colors.grey[200],
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.map,
                                    size: 40,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Map Preview',
                                    style: TextStyle(color: Colors.grey[500]),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Pin Marker Overlay
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.2,
                                        ),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.location_on,
                                        color: AppColors.primaryOrange,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        widget.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 2,
                                  height: 20,
                                  color: AppColors.primaryOrange,
                                ),
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryOrange,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.3,
                                        ),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Tap to Navigate Overlay
                          Positioned(
                            bottom: 10,
                            left: 10,
                            right: 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryOrange,
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primaryOrange.withValues(
                                      alpha: 0.4,
                                    ),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.directions,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Tap to Navigate',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                // Quick Navigation Buttons
                Row(
                  children: [
                    Expanded(
                      child: _buildMapButton(
                        icon: Icons.directions_car,
                        label: 'Drive',
                        color: Colors.blue,
                        onTap: () => _openMapsWithMode('driving'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildMapButton(
                        icon: Icons.directions_walk,
                        label: 'Walk',
                        color: Colors.green,
                        onTap: () => _openMapsWithMode('walking'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildMapButton(
                        icon: Icons.directions_bike,
                        label: 'Bike',
                        color: Colors.orange,
                        onTap: () => _openMapsWithMode('bicycling'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          _buildInfoCard(
            icon: Icons.phone,
            title: 'Contact',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildContactRow(Icons.phone, '+1 (555) 123-4567'),
                _buildContactRow(
                  Icons.email,
                  'contact@${widget.name.toLowerCase().replaceAll(' ', '')}.com',
                ),
                _buildContactRow(
                  Icons.language,
                  'www.${widget.name.toLowerCase().replaceAll(' ', '')}.com',
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          _buildInfoCard(
            icon: Icons.info_outline,
            title: 'About',
            content: Text(
              'Welcome to ${widget.name}! We are committed to serving you the best quality food with fresh ingredients. Our team of experienced chefs prepares each dish with love and care. Whether you\'re dining in or ordering for delivery, we guarantee you\'ll enjoy every bite.',
              style: TextStyle(color: Colors.grey[700], height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required Widget content,
  }) {
    return Container(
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
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.lightOrange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.primaryOrange),
              ),
              const SizedBox(width: 15),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          content,
        ],
      ),
    );
  }

  Widget _buildHoursRow(String day, String hours) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: TextStyle(color: Colors.grey[700])),
          Text(hours, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primaryOrange),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }

  Widget _buildGalleryContent() {
    final galleryImages = [
      FoodImages.classicBurger,
      FoodImages.doubleBurger,
      FoodImages.chickenBurger,
      FoodImages.veggieBurger,
      FoodImages.fries,
      FoodImages.chickenWings,
      FoodImages.pepperoniPizza,
      FoodImages.margheritaPizza,
      FoodImages.bbqChickenPizza,
    ];

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      delegate: SliverChildBuilderDelegate((context, index) {
        return GestureDetector(
          onTap: () {
            _showImageDialog(context, galleryImages[index]);
          },
          child: Hero(
            tag: 'gallery_$index',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: galleryImages[index],
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.lightOrange,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.lightOrange,
                  child: const Icon(
                    Icons.image,
                    color: AppColors.primaryOrange,
                  ),
                ),
              ),
            ),
          ),
        );
      }, childCount: galleryImages.length),
    );
  }

  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.contain,
              placeholder: (context, url) => Container(
                color: Colors.black54,
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Map Navigation Methods
  Widget _buildMapButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openMapsNavigation() async {
    // Restaurant coordinates (example: Jakarta)
    const double lat = -6.2088;
    const double lng = 106.8456;
    final String restaurantName = Uri.encodeComponent(widget.name);

    // Try Google Maps first, then fallback to web
    final Uri googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng&query_place_id=$restaurantName',
    );

    final Uri googleMapsDirectionsUrl = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&destination_place_id=$restaurantName&travelmode=driving',
    );

    try {
      if (await canLaunchUrl(googleMapsDirectionsUrl)) {
        await launchUrl(
          googleMapsDirectionsUrl,
          mode: LaunchMode.externalApplication,
        );
      } else if (await canLaunchUrl(googleMapsUrl)) {
        await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open maps application'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening maps: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _openMapsWithMode(String mode) async {
    const double lat = -6.2088;
    const double lng = 106.8456;

    final Uri url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&travelmode=$mode',
    );

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        // Fallback to web browser
        await launchUrl(url, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening navigation: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
