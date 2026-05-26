import 'package:flutter/material.dart';
import '../models.dart';

class DonateScreen extends StatefulWidget {
  final List<Item> myItems;
  final UserProfile currentUser;

  final Function(
    String name,
    ItemCategory category,
    String condition,
    String description,
    String location,
  ) onPublishDonation;

  final Function(String itemId) onDeleteItem;

  const DonateScreen({
    super.key,
    required this.myItems,
    required this.currentUser,
    required this.onPublishDonation,
    required this.onDeleteItem,
  });

  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends State<DonateScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();

  final _descriptionController = TextEditingController();

  final _locationController = TextEditingController();

  ItemCategory _selectedCategory = ItemCategory.clothes;

  String _selectedCondition = 'Good';

  final List<String> _conditions = [
    'New',
    'Like New',
    'Good',
    'Fair',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    widget.onPublishDonation(
      _nameController.text.trim(),
      _selectedCategory,
      _selectedCondition,
      _descriptionController.text.trim(),
      _locationController.text.trim(),
    );

    _nameController.clear();
    _descriptionController.clear();
    _locationController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Donation published successfully!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Donate an Item',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              20,
            ),
            side: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(
              20,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ITEM NAME
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Item Name',
                      hintText: 'Enter item name',
                      filled: true,
                      fillColor: const Color(
                        0xFFF8FAFC,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Enter item name';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // CATEGORY
                  DropdownButtonFormField<ItemCategory>(
                    value: _selectedCategory,
                    decoration: InputDecoration(
                      labelText: 'Category',
                      filled: true,
                      fillColor: const Color(
                        0xFFF8FAFC,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: ItemCategory.values.map((cat) {
                      return DropdownMenuItem(
                        value: cat,
                        child: Text(
                          '${cat.emoji} ${cat.displayName}',
                        ),
                      );
                    }).toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setState(() {
                          _selectedCategory = v;
                        });
                      }
                    },
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // CONDITION
                  DropdownButtonFormField<String>(
                    value: _selectedCondition,
                    decoration: InputDecoration(
                      labelText: 'Condition',
                      filled: true,
                      fillColor: const Color(
                        0xFFF8FAFC,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: _conditions.map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      );
                    }).toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setState(() {
                          _selectedCondition = v;
                        });
                      }
                    },
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // LOCATION TEXT BOX
                  TextFormField(
                    controller: _locationController,
                    decoration: InputDecoration(
                      labelText: 'Pickup / Shelf Location',
                      hintText: 'Enter your location',
                      filled: true,
                      fillColor: const Color(
                        0xFFF8FAFC,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Enter location';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // DESCRIPTION
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: 'Description',
                      hintText: 'Describe the item',
                      filled: true,
                      fillColor: const Color(
                        0xFFF8FAFC,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Enter description';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          0xFF059669,
                        ),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                      ),
                      onPressed: _submitForm,
                      child: const Text(
                        'Publish Donation',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'My Donations (${widget.myItems.length})',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 14),
        if (widget.myItems.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'No items donated yet.',
              ),
            ),
          )
        else
          ...widget.myItems.map(
            (item) {
              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(
                  bottom: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    16,
                  ),
                  side: BorderSide(
                    color: Colors.grey.shade200,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(
                    16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            Text(
                              item.location,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          widget.onDeleteItem(
                            item.id,
                          );
                        },
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
