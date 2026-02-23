import 'package:flutter/material.dart';

class ServiceProvider {
  final String name;
  final double rating;
  final String imageUrl;
  final int pricePerHour;

  ServiceProvider({
    required this.name,
    required this.rating,
    required this.imageUrl,
    required this.pricePerHour,
  });
}

class ServiceData {
  final String categoryTitle; // e.g., "Security"
  final String serviceName; // e.g., "SmartGuard Security"
  final IconData icon;
  final Color color;
  final double rating;
  final bool isVerified;
  final int basePrice;
  final String description;
  final List<ServiceProvider> providers;

  ServiceData({
    required this.categoryTitle,
    required this.serviceName,
    required this.icon,
    required this.color,
    required this.rating,
    required this.isVerified,
    required this.basePrice,
    required this.description,
    required this.providers,
  });
}

class ServicesDatabase {
  static final Map<String, ServiceData> services = {
    'Security': ServiceData(
      categoryTitle: 'Security',
      serviceName: 'SmartGuard Security',
      icon: Icons.security_rounded,
      color: const Color(0xFF3F51B5),
      rating: 4.8,
      isVerified: true,
      basePrice: 400,
      description:
          'Our SmartGuard Security service provides professional-grade equipment and thoroughly vetted security staff. We guarantee 24/7 monitoring, immediate response times, and complete peace of mind with our certified protection experts.',
      providers: [
        ServiceProvider(
          name: 'Rajesh Kumar',
          rating: 4.9,
          imageUrl: 'avatar_1',
          pricePerHour: 400,
        ),
        ServiceProvider(
          name: 'Priya Sharma',
          rating: 4.8,
          imageUrl: 'avatar_2',
          pricePerHour: 380,
        ),
        ServiceProvider(
          name: 'Amit Patel',
          rating: 4.7,
          imageUrl: 'avatar_3',
          pricePerHour: 390,
        ),
      ],
    ),
    'Cleaning': ServiceData(
      categoryTitle: 'Cleaning',
      serviceName: 'Sparkle Home Care',
      icon: Icons.cleaning_services_rounded,
      color: const Color(0xFF00BCD4),
      rating: 4.7,
      isVerified: true,
      basePrice: 300,
      description:
          'Sparkle Home Care specializes in comprehensive cleaning solutions with eco-friendly products. Our trained professionals ensure your home sparkles with deep cleaning, sanitization, and meticulous attention to every corner.',
      providers: [
        ServiceProvider(
          name: 'Sunita Devi',
          rating: 4.9,
          imageUrl: 'avatar_4',
          pricePerHour: 310,
        ),
        ServiceProvider(
          name: 'Meena Nair',
          rating: 4.7,
          imageUrl: 'avatar_5',
          pricePerHour: 290,
        ),
        ServiceProvider(
          name: 'Kavita Singh',
          rating: 4.6,
          imageUrl: 'avatar_6',
          pricePerHour: 300,
        ),
      ],
    ),
    'Repair': ServiceData(
      categoryTitle: 'Repair',
      serviceName: 'FixIt Pro',
      icon: Icons.home_repair_service_rounded,
      color: const Color(0xFFCDDC39),
      rating: 4.6,
      isVerified: true,
      basePrice: 350,
      description:
          'FixIt Pro offers expert repair services for all household needs. Our certified technicians handle everything from appliance repairs to furniture fixes with precision, efficiency, and guaranteed workmanship.',
      providers: [
        ServiceProvider(
          name: 'Deepak Rao',
          rating: 4.8,
          imageUrl: 'avatar_7',
          pricePerHour: 360,
        ),
        ServiceProvider(
          name: 'Suresh Menon',
          rating: 4.6,
          imageUrl: 'avatar_8',
          pricePerHour: 340,
        ),
        ServiceProvider(
          name: 'Vikram Joshi',
          rating: 4.5,
          imageUrl: 'avatar_9',
          pricePerHour: 350,
        ),
      ],
    ),
    'Plumbing': ServiceData(
      categoryTitle: 'Plumbing',
      serviceName: 'AquaFix Plumbing',
      icon: Icons.plumbing_rounded,
      color: const Color(0xFF2196F3),
      rating: 4.8,
      isVerified: true,
      basePrice: 350,
      description:
          'AquaFix Plumbing experts handle all water and drainage solutions with professional tools and expertise. From leak repairs to complete installations, our certified plumbers ensure quality service and long-lasting results.',
      providers: [
        ServiceProvider(
          name: 'Ramesh Gupta',
          rating: 4.9,
          imageUrl: 'avatar_',
          pricePerHour: 360,
        ),
        ServiceProvider(
          name: 'Ashok Verma',
          rating: 4.8,
          imageUrl: 'avatar_',
          pricePerHour: 350,
        ),
        ServiceProvider(
          name: 'Manoj Desai',
          rating: 4.7,
          imageUrl: 'avatar_',
          pricePerHour: 340,
        ),
      ],
    ),
    'Electric': ServiceData(
      categoryTitle: 'Electric',
      serviceName: 'PowerSafe Electric',
      icon: Icons.electrical_services_rounded,
      color: const Color(0xFF673AB7),
      rating: 4.9,
      isVerified: true,
      basePrice: 450,
      description:
          'PowerSafe Electric provides certified electrical services with safety as our top priority. Our licensed electricians handle installations, repairs, and maintenance with precision, ensuring your home\'s electrical system is secure and efficient.',
      providers: [
        ServiceProvider(
          name: 'Anil Reddy',
          rating: 4.9,
          imageUrl: 'avatar_',
          pricePerHour: 450,
        ),
        ServiceProvider(
          name: 'Sanjay Chopra',
          rating: 4.8,
          imageUrl: 'avatar_',
          pricePerHour: 440,
        ),
        ServiceProvider(
          name: 'Ravi Iyer',
          rating: 4.9,
          imageUrl: 'avatar_',
          pricePerHour: 460,
        ),
      ],
    ),
    'Gardening': ServiceData(
      categoryTitle: 'Gardening',
      serviceName: 'GreenGrow Gardens',
      icon: Icons.yard_rounded,
      color: const Color(0xFF4CAF50),
      rating: 4.7,
      isVerified: true,
      basePrice: 320,
      description:
          'GreenGrow Gardens transforms outdoor spaces into beautiful havens. Our expert gardeners provide landscaping, maintenance, and plant care services with knowledge of local flora and sustainable practices.',
      providers: [
        ServiceProvider(
          name: 'Gopal Krishna',
          rating: 4.8,
          imageUrl: 'avatar_',
          pricePerHour: 330,
        ),
        ServiceProvider(
          name: 'Prakash Naidu',
          rating: 4.7,
          imageUrl: 'avatar_',
          pricePerHour: 320,
        ),
        ServiceProvider(
          name: 'Balaji Rao',
          rating: 4.6,
          imageUrl: 'avatar_',
          pricePerHour: 310,
        ),
      ],
    ),
    'Painting': ServiceData(
      categoryTitle: 'Painting',
      serviceName: 'ColorCraft Painters',
      icon: Icons.format_paint_rounded,
      color: const Color(0xFFE91E63),
      rating: 4.8,
      isVerified: true,
      basePrice: 380,
      description:
          'ColorCraft Painters deliver premium painting services with attention to detail and quality finishes. Our skilled painters use top-grade materials and techniques to transform your spaces with vibrant, long-lasting colors.',
      providers: [
        ServiceProvider(
          name: 'Raju Kamble',
          rating: 4.9,
          imageUrl: 'avatar_',
          pricePerHour: 390,
        ),
        ServiceProvider(
          name: 'Santosh Pawar',
          rating: 4.8,
          imageUrl: 'avatar_',
          pricePerHour: 380,
        ),
        ServiceProvider(
          name: 'Dinesh Bhatt',
          rating: 4.7,
          imageUrl: 'avatar_',
          pricePerHour: 370,
        ),
      ],
    ),
    'Laundry': ServiceData(
      categoryTitle: 'Laundry',
      serviceName: 'FreshFold Laundry',
      icon: Icons.local_laundry_service_rounded,
      color: const Color(0xFF009688),
      rating: 4.6,
      isVerified: true,
      basePrice: 250,
      description:
          'FreshFold Laundry offers fast, efficient laundry services with care for your garments. Our professional team uses high-quality detergents and modern equipment to ensure your clothes are spotless and fresh.',
      providers: [
        ServiceProvider(
          name: 'Lakshmi Bai',
          rating: 4.7,
          imageUrl: 'avatar_',
          pricePerHour: 260,
        ),
        ServiceProvider(
          name: 'Anita Kulkarni',
          rating: 4.6,
          imageUrl: 'avatar_',
          pricePerHour: 250,
        ),
        ServiceProvider(
          name: 'Radha Pillai',
          rating: 4.5,
          imageUrl: 'avatar_',
          pricePerHour: 240,
        ),
      ],
    ),
  };

  static ServiceData? getServiceByCategory(String category) {
    return services[category];
  }

  static List<ServiceData> getAllServices() {
    return services.values.toList();
  }
}
