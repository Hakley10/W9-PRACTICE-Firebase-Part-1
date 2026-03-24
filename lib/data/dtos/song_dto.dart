    import 'dart:convert';

import '../../model/songs/song.dart';

class SongDto {
  static const String titleKey = 'name';
  static const String artistIdKey = 'artistsId';
  static const String durationKey = 'durationMs';
  static const String imageUrlKey = 'ImageUrl';   // in ms

  static Song fromJson(String id,Map<String, dynamic> json) {
    assert(json[titleKey] is String);
    assert(json[artistIdKey] is String);
    assert(json[durationKey] is int);
    assert(json[imageUrlKey]is String);

    return Song(
      id: id,
      title: json[titleKey],
      artist: json[artistIdKey],
      duration: Duration(milliseconds: json[durationKey]),
      imageUrl: json[imageUrlKey]
    );
  }

  /// Convert Song to JSON
  Map<String, dynamic> toJson(Song song) {
    return {
      titleKey: song.title,
      artistIdKey:song.artist,
      durationKey: song.duration.inMilliseconds,
      imageUrlKey:song.imageUrl.toString(),
    };
  }
}
