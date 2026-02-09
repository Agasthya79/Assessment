
import 'package:flutter/material.dart';
import '../models/product_collection_model.dart';
import '../widgets/collection_card.dart';

class CollectionListScreen extends StatefulWidget {
  const CollectionListScreen({super.key});

  @override
  State<CollectionListScreen> createState() => _CollectionListScreenState();
}

class _CollectionListScreenState extends State<CollectionListScreen> {
  int _expandedIndex = -1;


  final List<String> _localImages = [
    'assets/images/1.jpg',
    'assets/images/2.jpg',
    'assets/images/3.jpg',
    'assets/images/4.jpg',
    'assets/images/5.jpg',
    'assets/images/6.jpg',
    'assets/images/7.jpg',
    'assets/images/8.jpg',
    'assets/images/9.jpg',
    'assets/images/10.jpg',
    'assets/images/11.jpg',
    'assets/images/12.jpg',
    'assets/images/13.jpg',
    'assets/images/15.jpg',
  ];

  late final List<ProductCollection> _collections;

  @override
  void initState() {
    super.initState();

    _collections = List.generate(10, (index) {

        int numberOfImages = 3 + (index % 5);

        return ProductCollection(
          title: 'Collection ${index + 1}',
          imageUrls: List.generate(
            numberOfImages,
                (imgIndex) {
              int actualImageIndex = (imgIndex + (index * 2)) % _localImages.length;
              return _localImages[actualImageIndex];
            },
          ),
        );
      },
    );
  }

  void _toggleCollection(int index) {
    setState(() {

      if (_expandedIndex == index) {
        _expandedIndex = -1;
      } else {
        _expandedIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Collections'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: _collections.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return CollectionCard(
            collection: _collections[index],
            isExpanded: _expandedIndex == index,
            onTap: () => _toggleCollection(index),
          );
        },
      ),
    );
  }
}