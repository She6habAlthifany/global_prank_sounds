class PrankSound {
  final String id;
  final String title;
  final String fileName; // اسم ملف الـ mp3
  final String iconPath; // أيقونة لتمثيل الصوت
  final String categoryId; // لربطه بتصنيف معين
  final bool isFavorite;

  PrankSound({
    required this.id,
    required this.title,
    required this.fileName,
    required this.iconPath,
    required this.categoryId,
    this.isFavorite = false,
  });

  // تحويل البيانات من JSON (مفيد إذا كنت ستجلب الأصوات من API أو قاعدة بيانات محلية)
  factory PrankSound.fromJson(Map<String, dynamic> json) {
    return PrankSound(
      id: json['id'],
      title: json['title'],
      fileName: json['fileName'],
      iconPath: json['iconPath'],
      categoryId: json['categoryId'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}