import 'package:audioplayers/audioplayers.dart';

class AudioService {
  // إنشاء نسخة واحدة من المشغل (Singleton) لضمان عدم تداخل الأصوات
  static final AudioPlayer _player = AudioPlayer();

  // دالة لتشغيل الصوت من الـ Assets
  static Future<void> playPrank(String fileName) async {
    try {
      // التأكد من إيقاف أي صوت يعمل حالياً قبل بدء الصوت الجديد
      await _player.stop();
      await _player.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      print(" قم باصلاح هناك خطأ في تشغيل الصوت: $e");
    }
  }

  // دالة لإيقاف الصوت
  static Future<void> stopPrank() async {
    await _player.stop();
  }

  // التحكم في مستوى الصوت
  static Future<void> setVolume(double volume) async {
    await _player.setVolume(volume);
  }
}