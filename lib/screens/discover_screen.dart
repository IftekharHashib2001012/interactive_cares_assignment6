import 'package:flutter/material.dart';
import '../data/gallery_data.dart';
import '../widgets/app_button.dart';
import '../widgets/featured_card.dart';
import '../widgets/gallery_grid.dart';
import '../widgets/section_title.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = const EdgeInsets.symmetric(horizontal: 16);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // Top title
              Padding(
                padding: padding,
                child: Text(
                  "Discover",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),

              const SizedBox(height: 16),

              // Section title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SectionTitle(title: "WHAT'S NEW TODAY"),
              ),

              const SizedBox(height: 12),

              // Featured card
              Padding(
                padding: padding,
                child: FeaturedCard(
                  imagePath: GalleryData.featuredImage,
                  name: GalleryData.authorName,
                  tag: GalleryData.authorTag,
                ),
              ),

              const SizedBox(height: 18),

              // Browse all
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SectionTitle(title: "BROWSE ALL"),
              ),

              const SizedBox(height: 12),

              // Staggered grid
              Padding(
                padding: padding,
                child: GalleryGrid(
                  images: GalleryData.items.map((e) => e.imagePath).toList(),
                ),
              ),

              const SizedBox(height: 18),

              // See more
              Padding(
                padding: padding,
                child: AppButton(
                  text: "SEE MORE",
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("See more clicked!")),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}