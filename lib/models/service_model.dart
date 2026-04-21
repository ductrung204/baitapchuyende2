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

  static List<ServiceModel> getServices() {
    return [
      ServiceModel(
        id: '1',
        name: 'Cắt tóc nam',
        description: 'Cắt tóc theo phong cách hiện đại, trẻ trung',
        price: 50000,
        duration: 30,
        imageUrl: '',
        icon: '✂️',
        isPopular: true,
      ),
      ServiceModel(
        id: '2',
        name: 'Gội đầu dưỡng sinh',
        description: 'Massage da đầu thư giãn, giảm stress',
        price: 40000,
        duration: 25,
        imageUrl: '',
        icon: '💆',
        isPopular: true,
      ),
      ServiceModel(
        id: '3',
        name: 'Nhuộm tóc cao cấp',
        description: 'Nhuộm màu thời thượng, an toàn cho tóc',
        price: 350000,
        duration: 120,
        imageUrl: '',
        icon: '🎨',
        isPopular: false,
      ),
      ServiceModel(
        id: '4',
        name: 'Uốn tóc',
        description: 'Uốn xoăn tự nhiên, giữ nếp lâu',
        price: 400000,
        duration: 150,
        imageUrl: '',
        icon: '🔄',
        isPopular: false,
      ),
      ServiceModel(
        id: '5',
        name: 'Chăm sóc da mặt',
        description: 'Trị mụn, dưỡng trắng, se khít lỗ chân lông',
        price: 150000,
        duration: 45,
        imageUrl: '',
        icon: '🧖',
        isPopular: true,
      ),
      ServiceModel(
        id: '6',
        name: 'Tỉa lông mày',
        description: 'Tạo dáng lông mày đẹp tự nhiên',
        price: 30000,
        duration: 15,
        imageUrl: '',
        icon: '👁️',
        isPopular: false,
      ),
    ];
  }

  String get formattedPrice {
    return '${price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}đ';
  }

  String get formattedDuration {
    if (duration >= 60) {
      final hours = duration ~/ 60;
      final minutes = duration % 60;
      if (minutes == 0) return '$hours giờ';
      return '$hours giờ $minutes phút';
    }
    return '$duration phút';
  }
}
