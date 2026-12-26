import 'package:hive/hive.dart';

part 'song.g.dart';

@HiveType(typeId: 0)
class Song extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String artist;
  @HiveField(3)
  String album;
  @HiveField(4)
  String path;
  @HiveField(5)
  int duration;
  @HiveField(6)
  String? artworkPath;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.path,
    required this.duration,
    this.artworkPath,
  });
}
