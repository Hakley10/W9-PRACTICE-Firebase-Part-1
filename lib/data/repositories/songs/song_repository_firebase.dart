import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../model/songs/song.dart';
import '../../dtos/song_dto.dart';
import 'song_repository.dart';

class SongRepositoryFirebase extends SongRepository {
  final Uri songsUri = Uri.https('YOUR FIREBASE URL', '/songs.json');

  @override
  Future<List<Song>> fetchSongs() async {
    final http.Response response = await http.get(songsUri);

    if (response.statusCode == 200) {
      // 1 - Send the retrieved list of songs
      Map<String, dynamic> data = json.decode(response.body);
      List<Song> songs = [];
      // Loop through each song in the map
      data.forEach((songId, songInfo) {
        // Convert each song using SongDto
        Song song = SongDto.fromJson(songId, songInfo);
        songs.add(song);
      });

      return songs;
    } else {
      // 2- Throw expcetion if any issue
      throw Exception('Failed to load posts');
    }
  }

  @override
  Future<Song?> fetchSongById(String id) async {
    final Uri songUri = Uri.https('YOUR FIREBASE URL', '/songs/$id.json');
    final http.Response response = await http.get(songUri);

    if (response.statusCode == 200) {
      Map<String, dynamic>? songData = json.decode(response.body);

      if (songData != null) {
        return SongDto.fromJson(id, songData);
      }
      return null;
    } else {
      throw Exception('Failed to load song');
    }
  }
}
