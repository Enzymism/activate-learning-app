import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CourseCatalogPage extends StatelessWidget {
  const CourseCatalogPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Courses'),
      ),
      body: const Center(child: Text('Course Catalog')),
    );
  }
}
