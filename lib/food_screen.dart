import 'package:flutter/material.dart';

class HomeUiScreen extends StatelessWidget {
  const HomeUiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xffF7F7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      Text(
                        'Hello, Habib 👋',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        ' Cairo, Egypt',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                    CircleAvatar(
                    radius: 26,
                    backgroundImage: AssetImage("assets/images/WhatsApp Image 2026-02-01 at 8.13.53 AM.jpeg"),
                  ),
                ],
              ),

              SizedBox(height: 24),

               Text(
                'Categories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

               SizedBox(height: 12),

              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:  [
                    CategoryItem(title: 'Burger', emoji: '🍔',bgColor: Colors.orange.shade100),
                    CategoryItem(title: 'Pizza', emoji: '🍕',bgColor: Colors.red.shade100),
                    CategoryItem(title: 'Drinks', emoji: '🥤',bgColor: Colors.blue.shade100),
                    CategoryItem(title: 'Dessert', emoji: '🍩',bgColor: Colors.pink.shade100),
                    CategoryItem(title: 'BBQ', emoji: '🍗',bgColor: Colors.grey.shade300),
                    CategoryItem(title: 'Hotdog', emoji: '🌭',bgColor: Colors.brown.shade100,),
                  ],
                ),
              ),
              SizedBox(height: 24),

              Text(
                'Popular Deals 🔥',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

             SizedBox(height: 12),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
                children:[
                  DealCard(
                    title: 'Lunch Deal',
                    imagePath: 'assets/images/photo-1546069901-ba9599a7e63c.jpg',
                  ),
                  DealCard(
                    title: 'Family Pack',
                    imagePath: 'assets/images/photo-1555939594-58d7cb561ad1.jpg',
                  ),
                  DealCard(
                    title: '50% OFF',
                    imagePath: 'assets/images/photo-1484723091739-30a097e8f929.jpg',
                  ),
                  DealCard(
                    title: 'Morning Breakfast',
                    imagePath: 'assets/images/photo-1493770348161-369560ae357d.jpg',
                  ),
                ],
              ),

              SizedBox(height: 16),

              Text(
                'Nearby Restaurants',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              RestaurantItem(
                name: 'Happy Restaurant 1',
                image: 'assets/images/photo-1504674900247-0877df9cc836.jpg',
              ),
              RestaurantItem(
                name: 'Happy Restaurant 2',
                image: 'assets/images/photo-1504674900247-0877df9cc836.jpg',
              ),
              RestaurantItem(
                name: 'Happy Restaurant 3',
                image: 'assets/images/photo-1504674900247-0877df9cc836.jpg',
              ),
                Text(
                'Recent Orders',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 160,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: const [
                      OrderCard(title: 'Margherita\nPizza'),
                      SizedBox(width: 12),
                      OrderCard(title: 'Chicken\nShawarma'),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String title;
  final String emoji;
  final Color bgColor;

  const CategoryItem({
    super.key,
    required this.title,
    required this.emoji,
    required this.bgColor,

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: bgColor,
            ),
            child: Center(
              child: Text(
                emoji,
                style:TextStyle(
                  fontSize: 26,
                ),
              ),
            ),
          ),
            SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class DealCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const DealCard({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Image.asset(
            imagePath,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.black.withOpacity(0.3),
          ),
          Positioned(
            left: 12,
            bottom: 12,
            child: Text(
              title,
              style:   TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RestaurantItem extends StatelessWidget {
  final String name;
  final String image;

  const RestaurantItem({
    super.key,
    required this.name,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  image,
                  height: 65,
                  width: 65,
                  fit: BoxFit.cover,
                ),
              ),
                SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style:  TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                Text(
                    'BBQ · Burger · Fast Food',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                   SizedBox(height: 6),
                  Row(
                    children:  [
                      Icon(
                        Icons.star,
                        size: 14,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 4),
                      Text(
                        '4.5',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
         Padding(
          padding: EdgeInsets.only(left: 0),
          child: Divider(thickness: 0.9),
        ),
      ],
    );
  }
}
class OrderCard extends StatelessWidget {
  final String title;

  const OrderCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      height: 150,
      padding:  EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 22,
            color: Colors.orange,
          ),
         SizedBox(width: 14),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:   TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.15,
                ),
              ),
               SizedBox(height: 6),
                Text(
                'Delivered\nyesterday',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  height: 1.35,
                ),
              ),
            ],
          ),
          Spacer(),
          Text(
            'Re-order',
            style: TextStyle(
              fontSize: 14,
              color: Colors.deepPurple,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}