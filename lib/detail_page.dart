import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String itemTitle;
  const DetailPage({super.key, required this.itemTitle});

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, String>> productDetails = {
      'LAPTOP': {
        'image': 'https://tse2.mm.bing.net/th/id/OIP.fBUTDzb9Cn3T1XH5051RnAHaFQ?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
        'desc' :  'Legion laptops: Lenovo Legion 7 15IMHg05: Processor: Intel Core i7-10875H (8C/16T, 2.3/5.1GHz).'
      },
      'HP': {
        'image': 'https://m.media-amazon.com/images/I/71MBDTglV4L.jpg',
        'desc': 'The Samsung Galaxy A35 5G is a mid-range 5G smartphone featuring a 6.6-inch Super AMOLED display, Exynos 1380 processor, triple rear camera setup, 5000mAh battery, and up to 8GB RAM with 256GB storage.'
      },
      'TV': {
        'image': 'https://m.media-amazon.com/images/I/71R1ZcAYlRL.jpg',
        'desc': 'PURE BLACK OLED CONTRAST: Over 8 million self-lit pixels are precisely controlled to produce pure black with high brightness. Enhanced by XR Contrast Booster 15, witness contrast with deep, detailed blacks and dazzling highlights, making movies and shows come to life.'
      },
      'TABLET': {
        'image': 'https://tse2.mm.bing.net/th/id/OIP.MyRQbbj-QBmuG1giZ1Ul9QHaFM?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
        'desc': 'Sangat tipis untuk fitur-fitur yang ditawarkan.11 HUAWEI MatePad hadir dengan desain unibody logam premium. Dibentuk melalui proses upsetting, 10% lebih tipis namun 30% lebih tahan lama.12 Dapat dibawa kemana saja!'
      },
      'PC': {
        'image': 'https://9meters.com/wp-content/uploads/71MCfdRlyZL.jpg',
        'desc': 'Gaming hardware in 2025 is pushing boundaries across every category—from GPUs and CPUs to peripherals and furniture. With games demanding more visual fidelity and performance than ever before, choosing the right components is more than just chasing high specs. It’s about finding the right balance of power, comfort, future-proofing, and price. After extensively testing dozens of products this year, we’ve identified the standout options that will truly elevate your gaming experience.'
      },
      'SMARTWATCH': {
        'image': 'https://tse4.mm.bing.net/th/id/OIP.bjoL_YnKV0JirMXYadQ5HwHaHa?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
        'desc': 'The Huawei Smartwatch FIT Special Edition in Black is a stylish and feature-packed wearable that upgrades your daily life. Its stunning AMOLED display with ultra-clear pixel resolution offers an incredibly immersive visual experience, making every glance a delight. With its unique outfit-matching feature, simply snap a picture of your attire, and the watch generates a personalized style watch face instantly. The Always On Display (AOD) watch faces are always ready for a quick glance, ensuring you never miss a beat. Stay connected with Incoming Call Notifications and messages, and easily respond with Quick Replies. The HUAWEI TruSeen™ 5.0 with AI algorithm ensures continuous and accurate heart rate tracking, improving accuracy by 10%. The built-in GPS precisely tracks your movements, freeing you from the need for a phone. Embrace the perfect blend of style and performance with the Huawei Smartwatch FIT Special Edition.'
      },
    };

    final detail = productDetails[itemTitle];

    return Scaffold(
      appBar: AppBar(
        title: Text(itemTitle),
        backgroundColor: Colors.lightGreen,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                detail?['image'] ?? '',
                width: 150,
                height: 150,
              ),
              const SizedBox(height: 20),
              Text(
                itemTitle,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                detail?['desc'] ?? 'Deskripsi tidak tersedia.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
