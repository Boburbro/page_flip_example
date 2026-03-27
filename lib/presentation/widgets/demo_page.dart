import 'package:flutter/material.dart';
import '../../models/episode.dart';

class DemoPage extends StatelessWidget {
  final Episode episode;
  final int index;

  const DemoPage({super.key, required this.episode, required this.index});

  @override
  Widget build(BuildContext context) {
    if (episode.isGifPage) {
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Image.network(episode.gifUrl, fit: BoxFit.contain),
              ),
            ],
          ),
        ),
      );
    }

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                episode.title,
                style: const TextStyle(
                  fontSize: 32.0,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'GOT : ${episode.subTitle}',
                style: const TextStyle(
                  fontFamily: 'sans-serif',
                  fontSize: 24.0,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32.0),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      episode.body,
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Droid Sans',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              SizedBox(
                height: 400,
                width: double.infinity,
                child: Image.network(episode.imageUrl, fit: BoxFit.cover),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    (index + 1).toString(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: 'Droid Sans',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
            ],
          ),
        ),
      ),
    );
  }
}
