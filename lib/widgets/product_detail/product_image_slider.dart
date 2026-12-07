import 'package:material_ui/material_ui.dart';
import '../common/custom_network_image.dart';

class ProductImageSlider extends StatefulWidget {
  final List<String> images;
  final String thumbnail;

  const ProductImageSlider({
    super.key,
    required this.images,
    required this.thumbnail,
  });

  @override
  State<ProductImageSlider> createState() =>
      _ProductImageSliderState();
}

class _ProductImageSliderState
    extends State<ProductImageSlider> {
  int _currentIndex = 0;

  List<String> get _imageList {
    final validImages = widget.images
        .where((image) => image.trim().isNotEmpty)
        .toList();

    if (validImages.isEmpty) {
      return [widget.thumbnail];
    }

    return validImages;
  }

  @override
  void didUpdateWidget(
    covariant ProductImageSlider oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (_currentIndex >= _imageList.length) {
      _currentIndex = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final images = _imageList;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.15,
          child: Container(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(24),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: PageView.builder(
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: CustomNetworkImage(
                      imageUrl: images[index],
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        if (images.length > 1) ...[
          const SizedBox(height: 16),

          _buildPageIndicator(
            context,
            images.length,
          ),

          const SizedBox(height: 8),

          Text(
            '${_currentIndex + 1} / ${images.length}',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ],
    );
  }

  Widget _buildPageIndicator(
    BuildContext context,
    int imageCount,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 5,
      runSpacing: 5,
      children: List.generate(
        imageCount,
        (index) {
          final isSelected = index == _currentIndex;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 8,
            width: isSelected ? 24 : 8,
            decoration: BoxDecoration(
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(20),
            ),
          );
        },
      ),
    );
  }
}