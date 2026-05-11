import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../models/song_model.dart';

class AudioProvider extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Dữ liệu mẫu chạy trên Web
  List<SongModel> _playlist = [
    SongModel(id: '1', title: 'Song One', artist: 'Artist A', filePath: 'assets/audio/song1.mp3'),
    SongModel(id: '2', title: 'Song Two', artist: 'Artist B', filePath: 'assets/audio/song2.mp3'),
  ];

  int _currentIndex = 0;
  bool _isShuffle = false; 
  LoopMode _loopMode = LoopMode.off; 

  // Getters
  List<SongModel> get playlist => _playlist;
  SongModel get currentSong => _playlist[_currentIndex];
  bool get isPlaying => _audioPlayer.playing;
  Stream<Duration> get positionStream => _audioPlayer.positionStream;
  Stream<Duration?> get durationStream => _audioPlayer.durationStream;

  Future<void> playSong(int index) async {
    _currentIndex = index;
    await _audioPlayer.setAsset(_playlist[_currentIndex].filePath);
    _audioPlayer.play();
    notifyListeners();
  }

  void playPause() {
    if (_audioPlayer.playing) {
      _audioPlayer.pause();
    } else {
      _audioPlayer.play();
    }
    notifyListeners();
  }

  void next() {
    if (_currentIndex < _playlist.length - 1) {
      playSong(_currentIndex + 1);
    }
  }

  void previous() {
    if (_currentIndex > 0) {
      playSong(_currentIndex - 1);
    }
  }

  void toggleShuffle() {
    _isShuffle = !_isShuffle;
    notifyListeners();
  }
}