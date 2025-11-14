import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductListWidget extends StatelessWidget {
  final List<Product> data;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onRetry;
  final Function(int id, String name)? onDelete;

  const ProductListWidget({
    super.key,
    required this.data,
    required this.isLoading,
    this.errorMessage,
    required this.onRetry,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(errorMessage!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (data.isEmpty) {
      return const Center(child: Text('No hay productos'));
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        final product = data[index];
        return ListTile(
          title: Text(product.name),
          subtitle: Text('Precio: \$${product.price}'),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: onDelete != null
                ? () => onDelete!(product.id!, product.name)
                : null,
          ),
        );
      },
    );
  }
}
