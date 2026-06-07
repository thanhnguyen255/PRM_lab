import 'package:flutter/material.dart';

class FeatureItem {
  final String title;
  final String description;
  final String imagePath;
  final List<Color> gradientColors;

  const FeatureItem({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.gradientColors,
  });
}

final List<FeatureItem> featureItems = [
  const FeatureItem(
    title: 'Thư Viện Phong Phú',
    description:
        'Khám phá hàng nghìn cuốn sách và tài liệu chất lượng cao được chọn lọc kỹ càng cho bạn.',
    imagePath: 'assets/images/feature_library.png',
    gradientColors: [Color(0xFF7C3AED), Color(0xFF4C1D95)],
  ),
  const FeatureItem(
    title: 'Tìm Kiếm Thông Minh',
    description:
        'Tìm kiếm và khám phá nội dung phù hợp với nhu cầu của bạn một cách nhanh chóng và chính xác.',
    imagePath: 'assets/images/feature_search.png',
    gradientColors: [Color(0xFF1D4ED8), Color(0xFF312E81)],
  ),
  const FeatureItem(
    title: 'Đọc Mọi Lúc Mọi Nơi',
    description:
        'Tận hưởng trải nghiệm đọc sách mượt mà ngay cả khi không có kết nối internet.',
    imagePath: 'assets/images/feature_read.png',
    gradientColors: [Color(0xFFDB2777), Color(0xFF7C3AED)],
  ),
  const FeatureItem(
    title: 'Chia Sẻ & Kết Nối',
    description:
        'Chia sẻ những cuốn sách yêu thích và kết nối với cộng đồng đọc sách trên toàn thế giới.',
    imagePath: 'assets/images/feature_share.png',
    gradientColors: [Color(0xFF0D9488), Color(0xFF4C1D95)],
  ),
];
