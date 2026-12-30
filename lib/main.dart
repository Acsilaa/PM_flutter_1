import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pm_flutter_1/components/PlayerControls.dart';
import 'package:pm_flutter_1/components/PlayerTop.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final AudioPlayer _player = AudioPlayer();
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();
  PlatformFile? _selectedFile;
  Source? _source;
  bool _commandPending = false;
  bool _isPlaying = false;
  bool _completed = false;
  Duration _totalDuration = Duration.zero;
  Duration _position = Duration.zero;
  bool _loading = false;
  late final List<StreamSubscription<dynamic>> _subscriptions;

  @override
  void initState() {
    super.initState();
    _subscriptions = [
      _player.onPlayerStateChanged.listen((state) {
        if (mounted) setState(() => _isPlaying = state == PlayerState.playing);
      }),
      _player.onDurationChanged.listen((duration) {
        if (mounted) setState(() => _totalDuration = duration);
      }),
      _player.onPositionChanged.listen((position) {
        if (mounted && !_loading && !_completed) {
          setState(() => _position = position);
        }
      }),
      _player.onPlayerComplete.listen((_) {
        if (mounted && !_loading) {
          setState(() {
            _isPlaying = false;
            _completed = true;
            _position = _totalDuration;
          });
        }
      }),
    ];
  }

  void _showError(String message) {
    if (!mounted) return;
    _messengerKey.currentState?.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _selectFile(PlatformFile file) async {
    if (_loading || _commandPending) return;
    setState(() => _loading = true);
    try {
      // Keep the source available for seeking after playback completes.
      await _player.setReleaseMode(ReleaseMode.stop);
      await _player.stop();
      if (!mounted) return;
      setState(() {
        _selectedFile = null;
        _source = null;
        _isPlaying = false;
        _completed = false;
        _position = Duration.zero;
        _totalDuration = Duration.zero;
      });

      Source source;
      final path = file.path;
      if (!kIsWeb && path != null) {
        source = DeviceFileSource(path);
        try {
          await _player.setSource(source);
        } catch (_) {
          // Some pickers return paths that the audio backend cannot open.
          source = BytesSource(await file.readAsBytes(), mimeType: 'audio/mpeg');
          await _player.setSource(source);
        }
      } else {
        source = BytesSource(await file.readAsBytes(), mimeType: 'audio/mpeg');
        await _player.setSource(source);
      }

      if (!mounted) return;
      setState(() {
        _selectedFile = file;
        _source = source;
        _position = Duration.zero;
        _completed = false;
      });
      // Duration can arrive through the stream after the source is ready.
      try {
        final duration = await _player.getDuration();
        if (mounted && duration != null) {
          setState(() => _totalDuration = duration);
        }
      } catch (_) {
        // Playback can still proceed if the backend cannot report duration yet.
      }
    } catch (error) {
      _showError('Could not load audio: $error');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _togglePlay() async {
    if (_selectedFile == null || _source == null || _loading || _commandPending) return;
    _commandPending = true;
    try {
      if (_isPlaying) {
        await _player.pause();
      } else {
        if (_totalDuration > Duration.zero && _position >= _totalDuration) {
          await _player.seek(Duration.zero);
          if (mounted) {
            setState(() {
              _position = Duration.zero;
              _completed = false;
            });
          }
        }
        await _player.resume();
      }
    } catch (error) {
      _showError('Could not change playback: $error');
    } finally {
      _commandPending = false;
    }
  }

  Future<void> _seek(Duration target) async {
    if (_selectedFile == null || _loading || _commandPending) return;
    _commandPending = true;
    try {
      final ms = target.inMilliseconds.clamp(0, _totalDuration.inMilliseconds);
      final position = Duration(milliseconds: ms);
      await _player.seek(position);
      if (mounted) {
        setState(() {
          _position = position;
          _completed = false;
        });
      }
    } catch (error) {
      _showError('Could not seek: $error');
    } finally {
      _commandPending = false;
    }
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: _messengerKey,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Container(
              color: const Color.fromARGB(255, 18, 74, 67),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  PlayerTop(
                    selectedFile: _selectedFile,
                    isPlaying: _isPlaying,
                    totalDuration: _totalDuration,
                    position: _position,
                    onFileSelected: _selectFile,
                    isLoading: _loading,
                    onError: _showError,
                  ),
                  PlayerControls(
                    isPlaying: _isPlaying,
                    onPlayPause: _togglePlay,
                    onBack: () => _seek(_position - const Duration(seconds: 10)),
                    onForward: () => _seek(_position + const Duration(seconds: 10)),
                    onStart: () => _seek(Duration.zero),
                    onEnd: () => _seek(_totalDuration),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
