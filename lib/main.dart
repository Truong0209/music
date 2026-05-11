import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/audio_provider.dart';
import 'models/song_model.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AudioProvider(),
      child: const MaterialApp(home: HomeScreen(), debugShowCheckedModeBanner: false),
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AudioProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF191414), 
      appBar: AppBar(
        title: const Text('My Music', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: provider.playlist.length,
        itemBuilder: (context, index) {
          final song = provider.playlist[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8), 
              child: Image.asset('assets/images/default_album_art.png', width: 50, height: 50),
            ),
            title: Text(song.title, style: const TextStyle(color: Colors.white)),
            subtitle: Text(song.artist, style: const TextStyle(color: Colors.grey)),
            onTap: () => provider.playSong(index),
          );
        },
      ),
      // MINI PLAYER [cite: 1336]
      bottomNavigationBar: Container(
        height: 80, 
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          color: Color(0xFF282828), // Card Background [cite: 35]
          border: Border(top: BorderSide(color: Colors.black, width: 0.5)),
        ),
        child: Row(
          children: [
            const Icon(Icons.music_note, color: Color(0xFF1DB954), size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(provider.currentSong.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(provider.currentSong.artist, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            IconButton(
              icon: Icon(provider.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white),
              onPressed: () => provider.playPause(),
            ),
            IconButton(
              icon: const Icon(Icons.skip_next, color: Colors.white),
              onPressed: () => provider.next(),
            ),
          ],
        ),
      ),
    );
  }
}