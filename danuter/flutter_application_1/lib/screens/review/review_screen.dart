import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../home/home_screen.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  int _selectedTab = 0;
  int _driverRating = 0;
  int _restaurantRating = 0;
  int _foodRating = 0;
  final _reviewController = TextEditingController();

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave a Review'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTabBar(),
            const SizedBox(height: 25),
            _buildReviewContent(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: _buildSubmitButton(),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          _buildTab('Driver', 0),
          _buildTab('Restaurant', 1),
          _buildTab('Food', 2),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryOrange : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReviewContent() {
    switch (_selectedTab) {
      case 0:
        return _buildDriverReview();
      case 1:
        return _buildRestaurantReview();
      case 2:
        return _buildFoodReview();
      default:
        return _buildDriverReview();
    }
  }

  Widget _buildDriverReview() {
    return Column(
      children: [
        _buildReviewHeader(
          'Rate Shipper',
          Icons.delivery_dining,
          'John Rider',
          'Delivery Partner',
        ),
        const SizedBox(height: 25),
        _buildRatingStars(_driverRating, (rating) {
          setState(() {
            _driverRating = rating;
          });
        }),
        const SizedBox(height: 25),
        _buildReviewTags([
          'Fast Delivery',
          'Friendly',
          'Professional',
          'Careful',
          'On Time',
          'Good Communication',
        ]),
        const SizedBox(height: 25),
        _buildReviewInput(),
      ],
    );
  }

  Widget _buildRestaurantReview() {
    return Column(
      children: [
        _buildReviewHeader(
          'Rate Restaurant',
          Icons.restaurant,
          'Burger King',
          'Fast Food Restaurant',
        ),
        const SizedBox(height: 25),
        _buildRatingStars(_restaurantRating, (rating) {
          setState(() {
            _restaurantRating = rating;
          });
        }),
        const SizedBox(height: 25),
        _buildReviewTags([
          'Good Food',
          'Fast Preparation',
          'Clean',
          'Tasty',
          'Great Service',
          'Well Packed',
        ]),
        const SizedBox(height: 25),
        _buildReviewInput(),
      ],
    );
  }

  Widget _buildFoodReview() {
    return Column(
      children: [
        _buildReviewHeader(
          'Rate Food',
          Icons.lunch_dining,
          'Cheese Burger',
          'From Burger King',
        ),
        const SizedBox(height: 25),
        _buildRatingStars(_foodRating, (rating) {
          setState(() {
            _foodRating = rating;
          });
        }),
        const SizedBox(height: 25),
        _buildReviewTags([
          'Delicious',
          'Fresh',
          'Good Portion',
          'Value for Money',
          'Well Cooked',
          'Great Taste',
        ]),
        const SizedBox(height: 25),
        _buildReviewInput(),
      ],
    );
  }

  Widget _buildReviewHeader(String title, IconData icon, String name, String subtitle) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.lightOrange,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 50,
            color: AppColors.primaryOrange,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildRatingStars(int currentRating, Function(int) onRatingChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () {
            onRatingChanged(index + 1);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Icon(
              index < currentRating ? Icons.star : Icons.star_border,
              color: Colors.amber,
              size: 45,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildReviewTags(List<String> tags) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: tags.map((tag) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            tag,
            style: const TextStyle(fontSize: 13),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildReviewInput() {
    return TextField(
      controller: _reviewController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Write your review here...',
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
    );
  }

  Widget _buildSubmitButton() {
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
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Thank you for your review!'),
              backgroundColor: AppColors.green,
            ),
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
        },
        child: const Text('Submit Review'),
      ),
    );
  }
}
