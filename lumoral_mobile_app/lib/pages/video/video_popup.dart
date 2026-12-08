import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class VideoPopup extends StatefulWidget {
  final String assetName;
  const VideoPopup({super.key, required this.assetName});

  @override
  State<StatefulWidget> createState() {
    return _VideoPopupState();
  }
}

class _VideoPopupState extends State<VideoPopup> {
  late VideoPlayerController _controller;
  bool _showControls = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/videos/${widget.assetName}.mp4");

    _controller.addListener(() {
      setState(() {});
    });
    _controller.initialize().then((_) => setState(() {}));
    _controller.play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _closeVideo() {
    _controller.pause();
    context.read<EventStream>().emit(const Event(EventType.dismissPopup));
  }

  void _handleControls() {
    setState(() {
      _showControls = true;
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            _showControls = false;
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _closeVideo,
      child: Container(
        color: const Color.fromRGBO(0, 0, 0, 0.6),
        child: SafeArea(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    color: Colors.white, iconSize: 30, onPressed: _closeVideo, icon: const Icon(Icons.close)),
              ),
              Center(
                child: _controller.value.isInitialized
                    ? GestureDetector(
                        onTap: _handleControls,
                        child: AspectRatio(
                          aspectRatio: _controller.value.aspectRatio,
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: <Widget>[
                              VideoPlayer(_controller),
                              VideoProgressIndicator(_controller, allowScrubbing: true),
                              if (_showControls) _controls
                            ],
                          ),
                        ),
                      )
                    : CircularProgressIndicator(
                        color: AppColors.lightPurple,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _controls => Container(
        color: const Color.fromRGBO(0, 0, 0, 0.6),
        child: Center(
          child: IconButton(
            onPressed: () {
              setState(() {
                _controller.value.isPlaying ? _controller.pause() : _controller.play();
              });
            },
            icon: Icon(
              _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
              size: 50,
            ),
          ),
        ),
      );
}
