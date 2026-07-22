import 'package:flutter/material.dart';
import 'package:flutter_api_homework/data/data_base.dart';
import 'package:flutter_api_homework/design/app_colors.dart';
import 'package:flutter_api_homework/mappers/image_map.dart';
import 'package:flutter_api_homework/widgets/image_container.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController controller = ScrollController();
  final List<Photos> _items = [];
  bool _isLoading = false;
  int _page = 1;

  @override
  void initState() {
    super.initState();
    controller.addListener(_scrollListener);
    _fetchMoreItems();
  }

  void _scrollListener() {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 200) {
      _fetchMoreItems();
    }
  }

  Future<void> _fetchMoreItems() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final newItems = await dataBase(_page);
      setState(() {
        _items.addAll(newItems);
        _page++;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading photos: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller.removeListener(_scrollListener);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: AppColors.brandPrimaryColor,
        title: Center(
          child: Text(
            'Photos Collections',
            style: TextStyle(
                fontSize: 28,
                color: AppColors.brandLightColor,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: GridView.builder(
        controller: controller,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.85),
        itemCount: _items.length + (_isLoading ? 1 : 0),
        itemBuilder: (BuildContext context, int index) {
          if (index >= _items.length) {
            return const Center(child: CircularProgressIndicator());
          }
          final Photos photo = _items[index];
          return ImageContainer(photo: photo);
        },
      ),
    );
  }
}
