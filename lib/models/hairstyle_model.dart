class HairstyleModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String category; // short, medium, long, curly, undercut,...

  HairstyleModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
  });

  // Dữ liệu kiểu tóc mẫu
  static List<HairstyleModel> getHairstyles() {
    return [
      HairstyleModel(
        id: '1',
        name: 'Undercut',
        description: 'Tóc ngắn gọn gàng, hai bên cạo sát',
        imageUrl:
            'https://tse4.mm.bing.net/th/id/OIP.Wn7HthBG6UNA0pbcUO7v0wHaHN?pid=Api&P=0&h=180',
        category: 'short',
      ),
      HairstyleModel(
        id: '2',
        name: 'Pompadour',
        description: 'Kiểu tóc phồng vuốt ngược cổ điển',
        imageUrl:
            'https://tse3.mm.bing.net/th/id/OIP.CyaRSa9ou0BXP-Cb6euJMQHaHa?pid=Api&P=0&h=180',
        category: 'medium',
      ),
      HairstyleModel(
        id: '3',
        name: 'Fade',
        description: 'Tóc fade nhẹ nhàng, phong cách Hàn Quốc',
        imageUrl:
            'https://tse1.mm.bing.net/th/id/OIP.51x6NjoCm3SjyZxUf9iKOgHaHa?pid=Api&P=0&h=180',
        category: 'short',
      ),
      HairstyleModel(
        id: '4',
        name: 'Mullet',
        description: 'Kiểu tóc dài phía sau, ngắn phía trước',
        imageUrl:
            'https://tse4.mm.bing.net/th/id/OIP.xQO5IwEilctOHwYzpqPKUQHaHa?pid=Api&P=0&h=180',
        category: 'long',
      ),
      HairstyleModel(
        id: '5',
        name: 'Buzz Cut',
        description: 'Tóc cắt sát, mạnh mẽ và nam tính',
        imageUrl:
            'https://tse2.mm.bing.net/th/id/OIP.dVXI1WxdUDxxSJwrKMweKwHaLH?pid=Api&P=0&h=180',
        category: 'short',
      ),
      HairstyleModel(
        id: '6',
        name: 'Quiff',
        description: 'Tóc vuốt phồng trước trán',
        imageUrl:
            'https://tse3.mm.bing.net/th/id/OIP.CxwK6Cm3HKgOMNmt28XiGgHaJQ?pid=Api&P=0&h=180',
        category: 'medium',
      ),
    ];
  }
}
