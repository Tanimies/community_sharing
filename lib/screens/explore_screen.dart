import 'package:flutter/material.dart';
import '../models.dart';

class ExploreScreen extends StatefulWidget {
  final List<Item> items;
  final UserProfile currentUser;

  final Function(
    String itemId,
    String message,
    String name,
    String contact,
  ) onRequestClaim;

  const ExploreScreen({
    super.key,
    required this.items,
    required this.currentUser,
    required this.onRequestClaim,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _searchQuery = '';
  ItemCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final filteredItems = widget.items.where((item) {
      final matchesSearch = item.name.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
          item.description.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              );

      final matchesCategory =
          _selectedCategory == null || item.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // SEARCH
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search items...',
                  prefixIcon: const Icon(
                    Icons.search,
                  ),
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
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),

              const SizedBox(
                height: 14,
              ),

              // CATEGORY BUTTONS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChip(
                      label: const Text(
                        'All',
                      ),
                      selected: _selectedCategory == null,
                      selectedColor: const Color(
                        0xFF059669,
                      ),
                      labelStyle: TextStyle(
                        color: _selectedCategory == null
                            ? Colors.white
                            : Colors.black,
                      ),
                      onSelected: (_) {
                        setState(() {
                          _selectedCategory = null;
                        });
                      },
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    ...ItemCategory.values.map(
                      (category) {
                        final isSelected = _selectedCategory == category;

                        return Padding(
                          padding: const EdgeInsets.only(
                            right: 8,
                          ),
                          child: FilterChip(
                            label: Text(
                              '${category.emoji} ${category.displayName}',
                            ),
                            selected: isSelected,
                            selectedColor: const Color(
                              0xFF059669,
                            ),
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                            onSelected: (_) {
                              setState(
                                () {
                                  _selectedCategory = category;
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: filteredItems.isEmpty
              ? const Center(
                  child: Text(
                    'No items found',
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(
                    16,
                  ),
                  itemCount: filteredItems.length,
                  itemBuilder: (
                    context,
                    index,
                  ) {
                    final item = filteredItems[index];

                    return Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(
                        bottom: 14,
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFF8FAFC,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      12,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    item.category.emoji,
                                    style: const TextStyle(
                                      fontSize: 24,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 14,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        item.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Color(
                                            0xFF64748B,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  size: 14,
                                  color: Colors.grey,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Expanded(
                                  child: Text(
                                    item.location,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 14,
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(
                                    0xFF059669,
                                  ),
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  _showRequestDialog(
                                    context,
                                    item,
                                  );
                                },
                                child: const Text(
                                  'Request Item',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _showRequestDialog(
    BuildContext context,
    Item item,
  ) {
    final nameController = TextEditingController(
      text: widget.currentUser.name,
    );

    final phoneController = TextEditingController(
      text: widget.currentUser.contact,
    );

    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Request Item',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                TextField(
                  controller: noteController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Polite Note',
                    hintText: 'Write a polite message...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },
              child: const Text(
                'Cancel',
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(
                  0xFF059669,
                ),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    phoneController.text.trim().isEmpty ||
                    noteController.text.trim().isEmpty) {
                  return;
                }

                widget.onRequestClaim(
                  item.id,
                  noteController.text.trim(),
                  nameController.text.trim(),
                  phoneController.text.trim(),
                );

                Navigator.pop(
                  context,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Request submitted successfully!',
                    ),
                  ),
                );
              },
              child: const Text(
                'Submit Request',
              ),
            ),
          ],
        );
      },
    );
  }
}
