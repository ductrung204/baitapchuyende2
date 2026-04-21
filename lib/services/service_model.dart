class ServiceModel {
  final String id;
  final String name;
  final String description;
  final int price;
  final int duration;
  final String imageUrl;
  final String icon;
  final bool isPopular;

  ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.imageUrl,
    required this.icon,
    this.isPopular = false,
  });

  // Dữ liệu mẫu
  static List<ServiceModel> getServices() {
    return [
      ServiceModel(
        id: '1',
        name: 'Cắt tóc nam',
        description: 'Cắt tóc theo phong cách hiện đại, trẻ trung',
        price: 50000,
        duration: 30,
        imageUrl:
            'https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=500',
        icon: '✂️',
        isPopular: true,
      ),
      ServiceModel(
        id: '2',
        name: 'Gội đầu dưỡng sinh',
        description: 'Massage da đầu thư giãn, giảm stress',
        price: 40000,
        duration: 25,
        imageUrl:
            'https://images.unsplash.com/photo-1600948836101-f9ffda59d250?w=500',
        icon: '💆',
        isPopular: true,
      ),
      ServiceModel(
        id: '3',
        name: 'Nhuộm tóc cao cấp',
        description: 'Nhuộm màu thời thượng, an toàn cho tóc',
        price: 350000,
        duration: 120,
        imageUrl:
            'https://images.unsplash.com/photo-1562322140-8baeececf3df?w=500',
        icon: '🎨',
        isPopular: false,
      ),
      ServiceModel(
        id: '4',
        name: 'Uốn tóc',
        description: 'Uốn xoăn tự nhiên, giữ nếp lâu',
        price: 400000,
        duration: 150,
        imageUrl:
            'https://images.unsplash.com/photo-1595476108010-b4d1f102b1b1?w=500',
        icon: '🔄',
        isPopular: false,
      ),
      ServiceModel(
        id: '5',
        name: 'Chăm sóc da mặt',
        description: 'Trị mụn, dưỡng trắng, se khít lỗ chân lông',
        price: 150000,
        duration: 45,
        imageUrl:
            'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?w=500',
        icon: '🧖',
        isPopular: true,
      ),
      ServiceModel(
        id: '6',
        name: 'Tỉa lông mày',
        description: 'Tạo dáng lông mày đẹp tự nhiên',
        price: 30000,
        duration: 15,
        imageUrl:
            'https://images.unsplash.com/photo-1512295767273-ac109ac3acfa?w=500',
        icon: '👁️',
        isPopular: false,
      ),
    ];
  }

  // Format giá tiền
  String get formattedPrice {
    return '${price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}đ';
  }

  // Format thời gian
  String get formattedDuration {
    if (duration >= 60) {
      final hours = duration ~/ 60;
      final minutes = duration % 60;
      if (minutes == 0) {
        return '$hours giờ';
      }
      return '$hours giờ $minutes phút';
    }
    return '$duration phút';
  }
}
