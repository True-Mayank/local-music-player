import 'dart:io';
import 'package:hive/hive.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/song.dart';

class LibraryService {
  static const _libraryBoxName = 'library';
  static const _folderPathKey = 'selectedFolderPath';

  static final OnAudioQuery _audioQuery = OnAudioQuery();
  static Box? _libraryBox;

  static Future<void> init() async {
    _libraryBox = await Hive.openBox(_libraryBoxName);
  }

  static Box? get libraryBox => _libraryBox;

  static String? getSelectedFolderPath() {
    if (_libraryBox == null) return null;
    return _libraryBox!.get(_folderPathKey, defaultValue: null) as String?;
  }

  static Future<void> saveSelectedFolderPath(String path) async {
    if (_libraryBox == null) await init();
    await _libraryBox!.put(_folderPathKey, path);
  }

  static Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.storage.status;
      if (!status.isGranted) {
        status = await Permission.storage.request();
      }
      return status.isGranted;
    }
    return true;
  }

  static Future<List<Song>> scanFolder(String folderPath) async {
    final directory = Directory(folderPath);
    if (!await directory.exists()) return [];

    final songs = <Song>[];
    await for (final entity in directory.list(recursive: true, followLinks: false)) {
      if (entity is File) {
        final ext = entity.path.toLowerCase();
        if (ext.endsWith('.mp3') ||
            ext.endsWith('.m4a') ||
            ext.endsWith('.wav') ||
            ext.endsWith('.flac') ||
            ext.endsWith('.ogg') ||
            ext.endsWith('.aac')) {
          try {
            final stat = await entity.stat();
            final fileName = entity.path.split(Platform.pathSeparator).last;
            final title = fileName.contains('.')
                ? fileName.substring(0, fileName.lastIndexOf('.'))
                : fileName;

            final song = Song(
              id: entity.path,
              title: title,
              artist: 'Unknown Artist',
              album: 'Unknown Album',
              path: entity.path,
              duration: stat.size.toInt(),
              artworkPath: null,
            );
            songs.add(song);
          } catch (_) {
            continue;
          }
        }
      }
    }

    return songs;
  }

  static Future<List<Song>> loadLibrary() async {
    if (_libraryBox == null) await init();
    final songs = <Song>[];
    for (final key in _libraryBox!.keys) {
      final value = _libraryBox!.get(key);
      if (value is Song) {
        songs.add(value);
      }
    }
    return songs;
  }

  static Future<void> saveLibrary(List<Song> songs) async {
    if (_libraryBox == null) await init();
    await _libraryBox!.clear();
    for (final song in songs) {
      await _libraryBox!.add(song);
    }
  }

  static Future<List<Song>> pickFolderAndLoad() async {
    final hasPermission = await requestStoragePermission();
    if (!hasPermission) return [];

    final result = await FilePicker.platform.getDirectoryPath();
    if (result == null) return [];

    await saveSelectedFolderPath(result);
    final songs = await scanFolder(result);
    await saveLibrary(songs);
    return songs;
  }

  static Future<List<Song>> reloadLibrary() async {
    final folderPath = getSelectedFolderPath();
    if (folderPath == null) return [];
    final songs = await scanFolder(folderPath);
    await saveLibrary(songs);
    return songs;
  }
}
