class Episode {
  final String title;
  final String subTitle;
  final String body;
  final String imageUrl;
  final bool isGifPage;
  final String gifUrl;

  const Episode({
    required this.title,
    required this.subTitle,
    required this.body,
    required this.imageUrl,
    this.isGifPage = false,
    this.gifUrl = '',
  });
}
