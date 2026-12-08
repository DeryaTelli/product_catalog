import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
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
        .map((image) => image.trim())
        .where((image) => image.isNotEmpty)
        .toList();

    if (validImages.isNotEmpty) {
      return validImages;
    }

    if (widget.thumbnail.trim().isNotEmpty) {
      return [widget.thumbnail.trim()];
    }

    return [];
  }

  @override
  void didUpdateWidget(
    covariant ProductImageSlider oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (!listEquals(oldWidget.images, widget.images) ||
        oldWidget.thumbnail != widget.thumbnail) {
      _currentIndex = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final images = _imageList;

    final backgroundColor = isDark
        ? AppColors.darkProductImage
        : AppColors.lightProductImage;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.15,

          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: ColoredBox(
              color: backgroundColor,

              child: images.isEmpty
                  ? _buildEmptyImage(context)
                  : Stack(
                      fit: StackFit.expand,

                      children: [
                        PageView.builder(
                          key: ValueKey(images.join('|')),

                          itemCount: images.length,

                          physics:
                              const BouncingScrollPhysics(),

                          onPageChanged: (index) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },

                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.all(16),

                              child: CustomNetworkImage(
                                imageUrl: images[index],
                                width: double.infinity,
                                fit: BoxFit.contain,
                              ),
                            );
                          },
                        ),

                        if (images.length > 1)
                          Positioned(
                            right: 12,
                            bottom: 12,

                            child: _buildImageCounter(
                              context,
                              images.length,
                            ),
                          ),
                      ],
                    ),
            ),
          ),
        ),

        if (images.length > 1) ...[
          const SizedBox(height: 14),

          _buildPageIndicator(
            context,
            images.length,
          ),
        ],
      ],
    );
  }

  Widget _buildEmptyImage(BuildContext context) {
    return Center(
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 48,
        color: Theme.of(context)
            .colorScheme
            .onSurfaceVariant,
      ),
    );
  }

  Widget _buildImageCounter(
    BuildContext context,
    int imageCount,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCardBackground
                .withValues(alpha: 0.9)
            : AppColors.lightCardBackground
                .withValues(alpha: 0.9),

        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        '${_currentIndex + 1} / $imageCount',

        style: theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurface,
        ),
      ),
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
            curve: Curves.easeOutCubic,

            height: 6,
            width: isSelected ? 22 : 6,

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