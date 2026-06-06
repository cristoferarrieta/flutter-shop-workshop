import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  final List<Product> _products = [
    const Product(name: 'Café', price: 1500),
    const Product(name: 'Pan artesanal', price: 900),
    const Product(name: 'Leche', price: 1200),
    const Product(name: 'Queso', price: 2500),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _addProduct() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final product = Product(
      name: _nameController.text.trim(),
      price: double.parse(_priceController.text.trim().replaceAll(',', '.')),
    );

    setState(() {
      _products.add(product);
      _nameController.clear();
      _priceController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} agregado correctamente.')),
    );
  }

  void _clearProducts() {
    setState(_products.clear);
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese el nombre del producto.';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    final price = double.tryParse((value ?? '').trim().replaceAll(',', '.'));

    if (price == null) {
      return 'Ingrese un precio numérico.';
    }

    if (price <= 0) {
      return 'El precio debe ser mayor a 0.';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Smoke Shop'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(productCount: _products.length),
                  const SizedBox(height: 24),
                  _ProductForm(
                    formKey: _formKey,
                    nameController: _nameController,
                    priceController: _priceController,
                    onAddProduct: _addProduct,
                    validateName: _validateName,
                    validatePrice: _validatePrice,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Productos smoke',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      OutlinedButton.icon(
                        onPressed: _products.isEmpty ? null : _clearProducts,
                        icon: const Icon(Icons.cleaning_services_outlined),
                        label: const Text('Limpiar lista'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_products.isEmpty)
                    const _EmptyProducts()
                  else
                    ListView.separated(
                      itemCount: _products.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        return ProductCard(product: _products[index]);
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.productCount});

  final int productCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Flutter Smoke Shop',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Demo Flutter con datos smoke para practicar widgets, listas, validaciones y estado local.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 16),
          Chip(
            avatar: const Icon(Icons.inventory_2_outlined),
            label: Text('$productCount productos disponibles'),
          ),
        ],
      ),
    );
  }
}

class _ProductForm extends StatelessWidget {
  const _ProductForm({
    required this.formKey,
    required this.nameController,
    required this.priceController,
    required this.onAddProduct,
    required this.validateName,
    required this.validatePrice,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController priceController;
  final VoidCallback onAddProduct;
  final String? Function(String?) validateName;
  final String? Function(String?) validatePrice;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 320,
            child: TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.shopping_bag_outlined),
              ),
              textInputAction: TextInputAction.next,
              validator: validateName,
            ),
          ),
          SizedBox(
            width: 220,
            child: TextFormField(
              controller: priceController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Precio',
                prefixText: '₡',
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: validatePrice,
              onFieldSubmitted: (_) => onAddProduct(),
            ),
          ),
          FilledButton.icon(
            onPressed: onAddProduct,
            icon: const Icon(Icons.add),
            label: const Text('Agregar producto'),
          ),
        ],
      ),
    );
  }
}

class _EmptyProducts extends StatelessWidget {
  const _EmptyProducts();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(Icons.storefront_outlined, size: 56, color: colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            'No hay productos',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Agregue un producto smoke para verlo en la lista.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
