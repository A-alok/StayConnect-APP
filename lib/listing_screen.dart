import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'theme.dart';
import 'cart_data.dart';

class ListingScreen extends StatelessWidget {
  ListingScreen({super.key});

  final List<Map<String, dynamic>> mockListings = [
    {
      'title': 'Riverside Heritage Homestay',
      'location': 'Coorg, Karnataka',
      'host': 'Ananda',
      'price': '₹2,500',
      'image': 'https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?w=800&auto=format&fit=crop&q=80',
    },
    {
      'title': 'Sea Breeze Villa',
      'location': 'Goa, India',
      'host': 'Maria',
      'price': '₹3,200',
      'image': 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=800&auto=format&fit=crop&q=80',
    },
    {
      'title': 'Mountain View Retreat',
      'location': 'Manali, Himachal Pradesh',
      'host': 'Rohan',
      'price': '₹1,800',
      'image': 'https://images.unsplash.com/photo-1626621341517-bbf3799639ce?w=800&auto=format&fit=crop&q=80',
    },
    {
      'title': 'Desert Rose Safari Camp',
      'location': 'Jaisalmer, Rajasthan',
      'host': 'Vikram',
      'price': '₹4,500',
      'image': 'https://images.unsplash.com/photo-1599661046289-e31897846e41?w=800&auto=format&fit=crop&q=80',
    },
    {
      'title': 'Tranquil Backwaters Houseboat',
      'location': 'Alleppey, Kerala',
      'host': 'George',
      'price': '₹5,000',
      'image': 'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=800&auto=format&fit=crop&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Top Packages & Stays',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        foregroundColor: AppTheme.textPrimary,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded, size: 28),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        itemCount: mockListings.length,
        itemBuilder: (context, index) {
          final listing = mockListings[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 32.0),
            child: _ListingCard(
              title: listing['title'],
              location: listing['location'],
              host: listing['host'],
              price: listing['price'],
              imageUrl: listing['image'],
            ),
          );
        },
      ),
    );
  }
}

class _ListingCard extends StatelessWidget {
  final String title;
  final String location;
  final String host;
  final String price;
  final String imageUrl;

  const _ListingCard({
    required this.title,
    required this.location,
    required this.host,
    required this.price,
    required this.imageUrl,
  });

  void _showListingDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Handle bar
                        Center(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16, bottom: 16),
                            height: 6,
                            width: 48,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: Image.network(
                                imageUrl,
                                height: 300,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      title,
                                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accentColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '$price/nt',
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        color: AppTheme.accentColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, size: 24, color: Colors.amber[600]),
                                  const SizedBox(width: 4),
                                  Text(
                                    '4.9',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '(128 reviews)',
                                    style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 32),
                              Text('Location', style: Theme.of(context).textTheme.titleLarge),
                              const SizedBox(height: 16),
                              // Real Flutter Map
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: SizedBox(
                                    height: 220,
                                    child: FlutterMap(
                                      options: const MapOptions(
                                        initialCenter: LatLng(12.3375, 75.8069), // Coorg coordinates
                                        initialZoom: 13.0,
                                        interactionOptions: InteractionOptions(
                                          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                                        ),
                                      ),
                                      children: [
                                        TileLayer(
                                          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                          userAgentPackageName: 'com.stayconnect.stayconnect',
                                        ),
                                        MarkerLayer(
                                          markers: [
                                            Marker(
                                              point: const LatLng(12.3375, 75.8069),
                                              width: 48,
                                              height: 48,
                                              child: const Icon(
                                                Icons.location_on,
                                                color: AppTheme.primaryColor,
                                                size: 48,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 32),
                              Text('About this place', style: Theme.of(context).textTheme.titleLarge),
                              const SizedBox(height: 16),
                              Text(
                                'Experience the tranquil beauty in this heritage home. Situated right next to nature, this stay offers home-cooked local delicacies, guided walks, and an authentic experience away from the city noise.',
                                style: TextStyle(height: 1.6, color: AppTheme.textSecondary, fontSize: 16),
                              ),
                              const SizedBox(height: 100), // Space for sticky button
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Sticky Reserve Button
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        offset: const Offset(0, -10),
                        blurRadius: 20,
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            price,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
                          ),
                          Text('per night', style: TextStyle(color: AppTheme.textSecondary)),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          CartData().items.add(
                            CartItem(
                              title: title,
                              location: location,
                              price: price,
                              imageUrl: imageUrl,
                            ),
                          );
                          Navigator.pop(context); // Close the bottom sheet
                          Navigator.pushNamed(context, '/cart');
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                        ),
                        child: const Text('Reserve Now'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showListingDetails(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  imageUrl,
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star_rounded, size: 18, color: Colors.amber[600]),
                        const SizedBox(width: 4),
                        const Text('4.9', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$location • Hosted by $host',
                    style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '$price / night',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.accentColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: [
                      const _FeatureChip(icon: Icons.wifi, label: 'Free Wifi'),
                      const _FeatureChip(icon: Icons.food_bank_rounded, label: 'Meals Incl.'),
                      const _FeatureChip(icon: Icons.directions_bike_rounded, label: 'Bike Rental'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppTheme.primaryColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: AppTheme.primaryColor, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

