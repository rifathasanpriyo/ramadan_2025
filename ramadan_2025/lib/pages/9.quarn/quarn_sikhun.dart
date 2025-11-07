import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() {
    final videoId = YoutubePlayer.convertUrlToId("https://www.youtube.com/watch?v=70JS_WDKVhY");
    if (videoId != null) {
      _controller = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
        ),
      );
      setState(() {}); // Update UI after initialization
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // Properly dispose of the YouTube player controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "কুরআন শিখুন",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: _controller != null
          ? YoutubePlayerBuilder(
              player: YoutubePlayer(controller: _controller),
              builder: (context, player) {
                return Column(
                  children: [
                    player,
                    const SizedBox(height: 10),
                  ],
                );
              },
            )
          : const Center(child: CircularProgressIndicator()), // Show loader until player is ready
    );
  }
}
