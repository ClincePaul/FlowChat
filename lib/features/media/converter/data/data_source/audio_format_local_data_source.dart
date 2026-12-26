import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';
import 'package:flutter/material.dart';

class AudioFormatLocalDataSource {
  const AudioFormatLocalDataSource();

  List<AudioOutputFormat> getFormats() {
    return const [
      AudioOutputFormat(
        id: 'mp3',
        name: 'MP3',
        extension: '.mp3',
        description: 'mp3_desc',
        icon: Icons.graphic_eq_rounded,
        encoder: 'libmp3lame',
        muxer: 'mp3',
        mimeType: 'audio/mpeg',
      ),
      AudioOutputFormat(
        id: 'wav',
        name: 'WAV',
        extension: '.wav',
        description:'wav_desc',
        icon: Icons.waves_rounded,
        encoder: 'pcm_s16le',
        muxer: 'wav',
        mimeType: 'audio/wav',
      ),
      AudioOutputFormat(
        id: 'flac',
        name: 'FLAC',
        extension: '.flac',
        description: 'flac_desc',
        icon: Icons.high_quality_rounded,
        encoder: 'flac',
        muxer: 'flac',
        mimeType: 'audio/flac',
      ),
      AudioOutputFormat(
        id: 'aac',
        name: 'AAC',
        extension: '.aac',
        description:'aac_desc', 
        icon: Icons.music_note_rounded,
        encoder: 'aac',
        muxer: 'adts',
        mimeType: 'audio/aac',
      ),
      AudioOutputFormat(
        id: 'm4a',
        name: 'M4A',
        extension: '.m4a',
        description: 'm4a_desc',
        icon: Icons.audio_file_rounded,
        encoder: 'aac',
        muxer: 'ipod',
        mimeType: 'audio/mp4',
      ),
      AudioOutputFormat(
        id: 'ogg',
        name: 'OGG',
        extension: '.ogg',
        description: 'ogg_desc',
        icon: Icons.multitrack_audio_rounded,
        encoder: 'libvorbis',
        muxer: 'ogg',
        mimeType: 'audio/ogg',
      ),
      AudioOutputFormat(
        id: 'opus',
        name: 'OPUS',
        extension: '.opus',
        description: 'opus_desc',
        icon: Icons.spatial_audio_rounded,
        encoder: 'libopus',
        muxer: 'opus',
        mimeType: 'audio/ogg',
      ),
      AudioOutputFormat(
        id: 'aiff',
        name: 'AIFF',
        extension: '.aiff',
        description: 'aiff_desc',
        icon: Icons.library_music_rounded,
        encoder: 'pcm_s16be',
        muxer: 'aiff',
        mimeType: 'audio/aiff',
      ),
      AudioOutputFormat(
        id: 'ac3',
        name: 'AC3',
        extension: '.ac3',
        description: 'ac3_desc',
        icon: Icons.surround_sound_rounded,
        encoder: 'ac3',
        muxer: 'ac3',
        mimeType: 'audio/ac3',
      ),
    ];
  }
}