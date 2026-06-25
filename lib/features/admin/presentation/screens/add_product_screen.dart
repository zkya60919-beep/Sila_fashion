import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../shared/models/product_model.dart';

class AddProductScreen extends ConsumerStatefulWidget {
  const AddProductScreen({super.key});

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _discountPriceController = TextEditingController();
  final _stockController = TextEditingController();
  final _imageUrlController = TextEditingController();
  String _selectedCategory = 'Dresses';
  bool _isFeatured = false;
  bool _isNewArrival = true;

  final _categories = ['Dresses', 'Tops', 'Skirts', 'Pants', 'Outerwear', 'Accessories', 'Loungewear'];

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _discountPriceController.dispose();
    _stockController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Product'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field('Product Name', _nameController, required: true),
              const SizedBox(height: 16),
              _field('Description (Arabic)', _descController, required: true, maxLines: 3),
              const SizedBox(height: 16),
              _field('Price', _priceController, required: true, isNumber: true),
              const SizedBox(height: 16),
              _field('Discount Price (optional)', _discountPriceController, isNumber: true),
              const SizedBox(height: 16),
              _field('Stock Quantity', _stockController, required: true, isNumber: true),
              const SizedBox(height: 16),
              _field('Image URL', _imageUrlController, required: true),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => _selectedCategory = v!),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CheckboxListTile(
                      title: const Text('Featured'),
                      value: _isFeatured,
                      onChanged: (v) => setState(() => _isFeatured = v!),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ),
                  Expanded(
                    child: CheckboxListTile(
                      title: const Text('New Arrival'),
                      value: _isNewArrival,
                      onChanged: (v) => setState(() => _isNewArrival = v!),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Add Product', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController controller,
      {bool required = false, bool isNumber = false, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      validator: required ? (v) => v!.isEmpty ? 'Required' : null : null,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final mock = ref.read(mockDataProvider);
    final product = ProductModel(
      id: 'p_${const Uuid().v4().substring(0, 8)}',
      name: _nameController.text,
      description: _descController.text,
      brand: 'Sila',
      category: _selectedCategory,
      price: double.parse(_priceController.text),
      discountPrice: _discountPriceController.text.isNotEmpty
          ? double.parse(_discountPriceController.text)
          : null,
      stockQuantity: int.parse(_stockController.text),
      rating: 0,
      reviewCount: 0,
      soldCount: 0,
      images: [_imageUrlController.text],
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Default'],
      isFeatured: _isFeatured,
      isNewArrival: _isNewArrival,
      isBestSeller: false,
      isFlashSale: false,
      isActive: true,
      createdAt: DateTime.now(),
    );

    mock.addProduct(product);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product added successfully!')),
    );
    context.pop();
  }
}
