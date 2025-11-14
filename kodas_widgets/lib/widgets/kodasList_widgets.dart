import 'package:flutter/material.dart';
import 'button_widgets.dart';
import 'progressIndicator_widgets.dart';

class KodasListWidget<T> extends StatelessWidget {
  final List<T> items;
  final bool isLoading;
  final String? errorMessage;
  final Widget Function(BuildContext, T) itemBuilder;
  final VoidCallback onRetry;
  final String emptyMessage;

  const KodasListWidget({
    super.key,
    required this.items,
    required this.isLoading,
    required this.itemBuilder,
    required this.onRetry,
    this.errorMessage,
    this.emptyMessage = 'No se encontraron elementos',
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: KodasProgressIndicator(),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[300],
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            KodasButton(
              text: 'Reintentar',
              onPressed: onRetry,
            ),
          ],
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: const TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => itemBuilder(context, items[index]),
    );
  }
}
