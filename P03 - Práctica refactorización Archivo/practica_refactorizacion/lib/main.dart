import 'package:flutter/material.dart';
import 'package:practica_refactorizacion/data/sample_products.dart';
import 'package:practica_refactorizacion/models/product.dart';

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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5146D8),
        ),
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
        pageContent = ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            const Text(
              'Hola, bienvenido',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25243A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Descubre productos para tu día a día.',
              style: TextStyle(fontSize: 15, color: Color(0xFF77768A)),
            ),
            const SizedBox(height: 20),

            // Banner principal.
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE9E8FF),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'La tecnología que\nva contigo',
                    style: TextStyle(
                      fontSize: 23,
                      height: 1.15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25243A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Encuentra tus próximos productos favoritos.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF65647A)),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => setState(() => currentIndex = 1),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF5146D8),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.storefront_outlined),
                    label: const Text(
                      'Explorar catálogo',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),

            // Encabezado de sección.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Productos destacados',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF25243A),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => currentIndex = 1),
                  child: const Text(
                    'Ver todos',
                    style: TextStyle(
                      color: Color(0xFF5146D8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Tarjetas de productos destacados.
            ...products.take(2).map((product) {
              final isFavorite = favoriteIds.contains(product.id);

              return Card(
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFE9E8F0)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: product.color ,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      product.icon ,
                      size: 29,
                      color: const Color(0xFF373452),
                    ),
                  ),
                  title: Text(
                    product.name ,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25243A),
                    ),
                  ),
                  subtitle: Text(
                    '${product.category} · ${product.description}\n€${(product.price).toStringAsFixed(2)}',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: Color(0xFF77768A),
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () => toggleFavorite(product.id ),
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite
                          ? const Color(0xFFE45172)
                          : const Color(0xFF9291A2),
                    ),
                  ),
                ),
              );
            }),
          ],
        );
        break;

      // ---------------------------------------------------------------------
      // PANTALLA DE CATÁLOGO
      // ---------------------------------------------------------------------
      case 1:
        pageTitle = 'Catálogo';
        pageContent = ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            const Text(
              'Todos los productos',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25243A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Encuentra el producto que mejor se adapta a ti.',
              style: TextStyle(fontSize: 14, color: Color(0xFF77768A)),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => setState(() => currentIndex = 2),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF5146D8),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.favorite_border_rounded),
              label: const Text(
                'Ver mis favoritos',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Catálogo completo',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF25243A),
                  ),
                ),
                Text(
                  '${products.length} productos',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF858397),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Tarjetas de todos los productos.
            ...products.map((product) {
              final isFavorite = favoriteIds.contains(product.id);

              return Card(
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFE9E8F0)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: product.color ,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      product.icon ,
                      size: 29,
                      color: const Color(0xFF373452),
                    ),
                  ),
                  title: Text(
                    product.name ,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25243A),
                    ),
                  ),
                  subtitle: Text(
                    '${product.category} · ${product.description}\n€${(product.price).toStringAsFixed(2)}',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: Color(0xFF77768A),
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () => toggleFavorite(product.id ),
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite
                          ? const Color(0xFFE45172)
                          : const Color(0xFF9291A2),
                    ),
                  ),
                ),
              );
            }),
          ],
        );
        break;

      // ---------------------------------------------------------------------
      // PANTALLA DE FAVORITOS
      // ---------------------------------------------------------------------
      case 2:
        pageTitle = 'Favoritos';
        pageContent = ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            const Text(
              'Tus favoritos',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25243A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Aquí encontrarás los productos que has guardado.',
              style: TextStyle(fontSize: 14, color: Color(0xFF77768A)),
            ),
            const SizedBox(height: 22),
            if (favoriteProducts.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE9E8F0)),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.favorite_border_rounded,
                      size: 48,
                      color: Color(0xFFAAA9BA),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Todavía no tienes favoritos',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF25243A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Pulsa el corazón de un producto para guardarlo aquí.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Color(0xFF77768A)),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => setState(() => currentIndex = 1),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF5146D8),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.storefront_outlined),
                      label: const Text(
                        'Ir al catálogo',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Productos guardados',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25243A),
                    ),
                  ),
                  Text(
                    '${favoriteProducts.length} productos',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF858397),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Tarjetas de los productos favoritos.
              ...favoriteProducts.map((product) {
                final isFavorite = favoriteIds.contains(product.id);

                return Card(
                  color: Colors.white,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: const BorderSide(color: Color(0xFFE9E8F0)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: product.color,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        product.icon,
                        size: 29,
                        color: const Color(0xFF373452),
                      ),
                    ),
                    title: Text(
                      product.name ,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF25243A),
                      ),
                    ),
                    subtitle: Text(
                      '${product.category} · ${product.description}\n€${(product.price).toStringAsFixed(2)}',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: Color(0xFF77768A),
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () => toggleFavorite(product.id),
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFavorite
                            ? const Color(0xFFE45172)
                            : const Color(0xFF9291A2),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ],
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
