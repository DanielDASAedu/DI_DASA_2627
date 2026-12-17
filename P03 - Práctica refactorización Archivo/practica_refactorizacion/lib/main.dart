import 'package:flutter/material.dart';
import 'package:practica_refactorizacion/data/sample_products.dart';
import 'package:practica_refactorizacion/models/product.dart';
import 'package:practica_refactorizacion/screens/favorites_screen.dart';
import 'package:practica_refactorizacion/screens/home_screen.dart';
import 'package:practica_refactorizacion/screens/products_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechStore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5146D8)),
        scaffoldBackgroundColor: const Color(0xFFF5F5FA),
      ),
      home: const StoreApp(),
    );
  }
}

class StoreApp extends StatefulWidget {
  const StoreApp({super.key});

  @override
  State<StoreApp> createState() => _StoreAppState();
}

class _StoreAppState extends State<StoreApp> {
  int currentIndex = 0;

  // Datos de los productos: se emplean los productos fijos de sample_products
  final List<Product> products = SampleProducts.products;

  // Se inicia con un favorito para que la pantalla tenga contenido visible.
  final Set<int> favoriteIds = {2};

  void toggleFavorite(int productId) {
    setState(() {
      if (favoriteIds.contains(productId)) {
        favoriteIds.remove(productId);
      } else {
        favoriteIds.add(productId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    String pageTitle;
    Widget pageContent;

    final favoriteProducts = products
        .where((product) => favoriteIds.contains(product.id))
        .toList();

    // Navegación sencilla: se selecciona el contenido según currentIndex.
    switch (currentIndex) {
      // ---------------------------------------------------------------------
      // PANTALLA DE INICIO
      // ---------------------------------------------------------------------
      case 0:
        pageTitle = 'Inicio';
        pageContent = HomeScreen(
          products: products,
          updateScreen: () => setState(() => currentIndex = 1),
          favoriteIds: favoriteIds,
          toggleFavorite: toggleFavorite,
        );
        break;

      // ---------------------------------------------------------------------
      // PANTALLA DE CATÁLOGO
      // ---------------------------------------------------------------------
      case 1:
        pageTitle = 'Catálogo';
        pageContent = ProductsScreen(
          products: products,
          updateScreen: () => setState(() => currentIndex = 2),
          favoriteIds: favoriteIds,
          toggleFavorite: toggleFavorite,
        );
        break;

      // ---------------------------------------------------------------------
      // PANTALLA DE FAVORITOS
      // ---------------------------------------------------------------------
      case 2:
        pageTitle = 'Favoritos';
        pageContent = FavoritesScreen(
          favoriteProducts: favoriteProducts,
          favoriteIds: favoriteIds,
          updateScreen: () => setState(() => currentIndex = 1),
          toggleFavorite: toggleFavorite,
        );
        break;

      default:
        pageTitle = 'Inicio';
        pageContent = const Center(
          child: Text('No se ha encontrado la pantalla.'),
        );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          pageTitle,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        backgroundColor: const Color(0xFFF5F5FA),
        elevation: 0,
      ),
      body: pageContent,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE9E8FF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Catálogo',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
