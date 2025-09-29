/// Represents HLS / DASH track which can be played within player
class BetterPlayerAsmsTrack {
  ///Id of the track
  final String? id;

  ///Width in px of the track
  final int? width;

  ///Height in px of the track
  final int? height;

  ///Bitrate in px of the track
  final int? bitrate;

  ///Frame rate of the track
  final int? frameRate;

  ///Codecs of the track
  final String? codecs;

  ///mimeType of the video track
  final String? mimeType;

  BetterPlayerAsmsTrack(this.id, this.width, this.height, this.bitrate, this.frameRate, this.codecs, this.mimeType);

  factory BetterPlayerAsmsTrack.defaultTrack() {
    return BetterPlayerAsmsTrack('', 0, 0, 0, 0, '', '');
  }

  factory BetterPlayerAsmsTrack.fromJson(Map<String, dynamic> json) {
    return BetterPlayerAsmsTrack(
      json['id'] as String?,
      json['width'] as int?,
      json['height'] as int?,
      json['bitrate'] as int?,
      json['frameRate'] as int?,
      json['codecs'] as String?,
      json['mimeType'] as String?,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BetterPlayerAsmsTrack &&
        width == other.width &&
        height == other.height &&
        bitrate == other.bitrate &&
        frameRate == other.frameRate &&
        codecs == other.codecs &&
        mimeType == other.mimeType;
  }

  @override
  int get hashCode => Object.hash(id, width, height, bitrate, frameRate, codecs, mimeType);
}
