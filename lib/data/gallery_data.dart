class GalleryItem {
  final String imagePath;
  const GalleryItem(this.imagePath);
}

class GalleryData {
  static const featuredImage = 'assets/images/p1.jpg';
  static const authorName = 'Iftekhar Rahman';
  static const authorTag = '@iftekhar_rahman';

  static const items = <GalleryItem>[
    GalleryItem('assets/images/p2.jpg'),
    GalleryItem('assets/images/p3.jpg'),
    GalleryItem('assets/images/p4.jpg'),
    GalleryItem('assets/images/p5.jpg'),
    GalleryItem('assets/images/p6.jpg'),
    GalleryItem('assets/images/p7.jpg'),
    GalleryItem('assets/images/p8.jpg'),
    GalleryItem('assets/images/p9.jpg'),
    GalleryItem('assets/images/p10.jpg'),
    GalleryItem('assets/images/p11.jpg'),
  ];
}