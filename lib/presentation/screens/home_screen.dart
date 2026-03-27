import 'package:flutter/material.dart';
import 'package:page_flip/page_flip.dart';

import '../../data/dummy_data.dart';
import '../widgets/demo_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = GlobalKey<PageFlipWidgetState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageFlipWidget(
        key: _controller,
        backgroundColor: const Color.fromARGB(232, 255, 255, 255),
        initialIndex: 0,
        lastPage: Container(
          color: Colors.white,
          child: const Center(child: Text('Last Page!')),
        ),
        children: <Widget>[
          for (var i = 0; i < gameOfThronesEpisodes.length; i++)
            DemoPage(episode: gameOfThronesEpisodes[i], index: i),
        ],
      ),
    );
  }
}
