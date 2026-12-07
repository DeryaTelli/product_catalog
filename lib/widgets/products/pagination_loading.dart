import 'package:material_ui/material_ui.dart';
class PaginationLoading extends StatelessWidget {
  final bool isLoading;

  final bool hasMore;

  final String? errorMessage;

  final VoidCallback onRetry;

  const PaginationLoading({
    super.key,
    required this.isLoading,
    required this.hasMore,
    required this.onRetry,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (isLoading) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
              ),
            ),

            const SizedBox(width: 12),

            Flexible(
              child: Text(
                'Daha fazla ürün yükleniyor...',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      );
    }

    if (errorMessage != null) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: colorScheme.error,
              size: 28,
            ),

            const SizedBox(height: 8),

            Text(
              errorMessage!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Tekrar dene'),
            ),
          ],
        ),
      );
    }

    if (!hasMore) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              size: 20,
              color: colorScheme.primary,
            ),

            const SizedBox(width: 8),

            Flexible(
              child: Text(
                'Tüm ürünler gösteriliyor.',
                style: theme.textTheme.bodySmall
                    ?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: TextButton(
          onPressed: onRetry,
          child: const Text('Daha fazla ürün göster'),
        ),
      ),
    );
  }
}