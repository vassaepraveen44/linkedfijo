import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';

class ServicesList extends StatelessWidget {
  const ServicesList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Example data - you could fetch these from an API
    final services = [
      const ServiceCard(
        title: 'Car Mechanic',
        description: 'Expert vehicle repair and maintenance at your doorstep.',
        rating: '4.9',
        ratingCount: '(19k)',
        imageUrl: ImageConstants.electrician, // replace with your own
        isMostBooked: true,
      ),
      const ServiceCard(
        title: 'Plumber',
        description: 'Skilled plumbing and leak repairs on demand.',
        rating: '4.8',
        ratingCount: '(11k)',
        imageUrl: ImageConstants.electrician, // replace with your own
      ),
      const ServiceCard(
        title: 'Electrician',
        description: 'Certified professional for all your electrical needs.',
        rating: '4.7',
        ratingCount: '(8k)',
        imageUrl: ImageConstants.electrician, // replace with your own
      ),
      // Add more ServiceCard entries as needed
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Most used services',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 220, // Adjust height to fit your card’s size
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: services.length,
            itemBuilder: (context, index) {
              return services[index];
            },
            separatorBuilder: (context, index) => const SizedBox(width: 16),
          ),
        ),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  /// Main title for the service (e.g., "Car Mechanic")
  final String title;

  /// Subtitle/description for the service
  final String description;

  /// The service's rating value (e.g., "4.9")
  final String rating;

  /// Number of rating counts or any additional text for the rating (e.g., "(19k)")
  final String ratingCount;

  /// Whether this service is marked as "Most Booked"
  final bool isMostBooked;

  /// An image asset or network URL for the service
  final String imageUrl;

  const ServiceCard({
    Key? key,
    required this.title,
    required this.description,
    required this.rating,
    required this.ratingCount,
    required this.imageUrl,
    this.isMostBooked = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Container(
        width: 200, // Adjust width as needed
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imageUrl,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),
            // Title
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            // Description
            Text(
              description,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 8),

            // Bottom row with "Most Booked" + rating
            Row(
              children: [
                // "Most Booked" badge
                if (isMostBooked) ...[
                  const Icon(
                    Icons.emoji_events,
                    color: Colors.orange,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Most Booked',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange[800],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                ],

                // Star icon
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 16,
                ),
                const SizedBox(width: 4),

                // Rating text
                Text(
                  '$rating $ratingCount',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
