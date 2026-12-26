import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/theme_service.dart';
import '../services/library_service.dart';
import '../services/audio_service.dart';
import '../models/song.dart';
import 'now_playing.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  List<Song> _songs = [];
  bool _isLoading = false;
  bool _hasSelectedFolder = false;

  @override
  void initState() {
    super.initState();
    _loadLibrary();
  }

  Future<void> _loadLibrary() async {
    setState(() => _isLoading = true);
    final folderPath = LibraryService.getSelectedFolderPath();
    if (folderPath != null) {
      setState(() => _hasSelectedFolder = true);
      final songs = await LibraryService.loadLibrary();
      setState(() {
        _songs = songs;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _selectFolder() async {
    setState(() => _isLoading = true);
    final songs = await LibraryService.pickFolderAndLoad();
    setState(() {
      _songs = songs;
      _hasSelectedFolder = true;
      _isLoading = false;
    });
  }

  Future<void> _refreshLibrary() async {
    setState(() => _isLoading = true);
    final songs = await LibraryService.reloadLibrary();
    setState(() {
      _songs = songs;
      _isLoading = false;
    });
  }

  void _playSong(Song song) {
    AudioService.instance.play(song);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NowPlayingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('settings').listenable(),
      builder: (context, box, _) {
        final themeMode = ThemeService.getThemeMode(box);
        final isDark = themeMode == 'dark' ||
            (themeMode == 'system' &&
                MediaQuery.of(context).platformBrightness == Brightness.dark);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Library'),
            centerTitle: false,
            actions: [
              if (_hasSelectedFolder)
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _refreshLibrary,
                ),
            ],
          ),
          body: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _hasSelectedFolder && _songs.isNotEmpty
                  ? Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${_songs.length} songs',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.6),
                                      ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.play_arrow),
                                onPressed: () {
                                  if (_songs.isNotEmpty) {
                                    _playSong(_songs.first);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _songs.length,
                            itemBuilder: (context, index) {
                              final song = _songs[index];
                              return ListTile(
                                leading: song.artworkPath != null &&
                                        File(song.artworkPath!).existsSync()
                                    ? Image.file(
                                        File(song.artworkPath!),
                                        width: 48,
                                        height: 48,
                                        fit: BoxFit.cover,
                                      )
                                    : const Icon(
                                        Icons.music_note,
                                        size: 48,
                                        color: Colors.grey,
                                      ),
                                title: Text(song.title),
                                subtitle: Text(
                                  '${song.artist} - ${song.album}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: const Icon(Icons.play_circle),
                                onTap: () => _playSong(song),
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.folder_open,
                            size: 80,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.3),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'No music folder selected',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Select a folder to load your music files',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.6),
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          ElevatedButton.icon(
                            onPressed: _selectFolder,
                            icon: const Icon(Icons.folder),
                            label: const Text('Select Music Folder'),
                          ),
                        ],
                      ),
                    ),
          floatingActionButton: _hasSelectedFolder
              ? FloatingActionButton(
                  onPressed: _refreshLibrary,
                  child: const Icon(Icons.refresh),
                )
              : null,
        );
      },
    );
  }
}
