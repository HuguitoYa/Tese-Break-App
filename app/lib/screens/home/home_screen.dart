
import 'package:flutter/material.dart';
import '../../models/cart_item.dart';
import '../orders/cart_screen.dart';
import '../../services/cart_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color primaryColor = Color(0xFF123B5D);
  static const Color accentColor = Color(0xFF00A6A6);

  int _selectedCategory = 0;
  int _selectedIndex = 0;

  final List<String> _categories = [
    'Todos',
    'Desayunos',
    'Comidas',
    'Bebidas',
    'Snacks',
  ];

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Molletes',
      'description': 'Pan con frijoles y queso gratinado',
      'price': 35.0,
      'category': 'Desayunos',
      'icon': Icons.breakfast_dining,
    },
    {
      'name': 'Chilaquiles',
      'description': 'Totopos con salsa verde o roja',
      'price': 45.0,
      'category': 'Desayunos',
      'icon': Icons.restaurant,
    },
    {
      'name': 'Torta',
      'description': 'Torta preparada con ingredientes frescos',
      'price': 40.0,
      'category': 'Comidas',
      'icon': Icons.lunch_dining,
    },
    {
      'name': 'Sándwich',
      'description': 'Sándwich de jamón y queso',
      'price': 32.0,
      'category': 'Comidas',
      'icon': Icons.bakery_dining,
    },
    {
      'name': 'Agua natural',
      'description': 'Agua fresca del día',
      'price': 18.0,
      'category': 'Bebidas',
      'icon': Icons.local_drink,
    },
    {
      'name': 'Café',
      'description': 'Café caliente recién preparado',
      'price': 22.0,
      'category': 'Bebidas',
      'icon': Icons.coffee,
    },
    {
      'name': 'Papas',
      'description': 'Papas crujientes',
      'price': 25.0,
      'category': 'Snacks',
      'icon': Icons.fastfood,
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    if (_selectedCategory == 0) {
      return _products;
    }

    return _products
        .where(
          (product) =>
              product['category'] == _categories[_selectedCategory],
        )
        .toList();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildCategory(int index) {
    final bool selected = _selectedCategory == index;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(_categories[index]),
        selected: selected,
        selectedColor: accentColor,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: selected ? Colors.white : primaryColor,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(
          color: selected ? accentColor : Colors.grey.shade300,
        ),
        onSelected: (_) {
          setState(() {
            _selectedCategory = index;
          });
        },
      ),
    );
  }

  
Widget _buildProduct(Map<String, dynamic> product) {
  return Container(
    margin: const EdgeInsets.only(bottom: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade200),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 66,
            height: 66,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              product['icon'] as IconData,
              color: primaryColor,
              size: 34,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'] as String,
                  style: const TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  product['description'] as String,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${(product['price'] as double).toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: accentColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              CartService.instance.addItem(
                CartItem(
                  id: product['name'] as String,
                  name: product['name'] as String,
                  description: product['description'] as String,
                  price: product['price'] as double,
                  category: product['category'] as String,
                ),
              );

              _showMessage(
                '${product['name']} agregado al carrito.',
              );
            },
            icon: const Icon(
              Icons.add_circle,
              color: accentColor,
              size: 30,
            ),
          ),
        ],
      ),
    ),
  );
}


  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
Row(
  children: [
    const Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TESE-BREAK',
            style: TextStyle(
              color: primaryColor,
              fontSize: 23,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 4),
          Text(
            '¡Bienvenido!',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
        ],
      ),
    ),
    AnimatedBuilder(
      animation: CartService.instance,
      builder: (context, child) {
        final count = CartService.instance.itemCount;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CartScreen(),
                  ),
                );
              },
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: primaryColor,
                size: 28,
              ),
            ),
            if (count > 0)
              Positioned(
                right: 2,
                top: 2,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 19,
                    minHeight: 19,
                  ),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    ),
    const SizedBox(width: 8),
    Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Icon(
        Icons.person_outline,
        color: primaryColor,
        size: 27,
      ),
    ),
  ],
),

            const SizedBox(height: 26),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '¡Ahorra tiempo en tu descanso!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Realiza tus pedidos anticipadamente y recógelos sin largas filas.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Categorías',
              style: TextStyle(
                color: primaryColor,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  _categories.length,
                  _buildCategory,
                ),
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Productos disponibles',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${_filteredProducts.length} productos',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ..._filteredProducts.map(_buildProduct),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder(
    IconData icon,
    String title,
    String description,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 70, color: accentColor),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                color: primaryColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHomeContent(),
      _buildPlaceholder(
        Icons.receipt_long,
        'Mis pedidos',
        'Aquí podrás consultar tus pedidos y su estado.',
      ),
      _buildPlaceholder(
        Icons.person_outline,
        'Mi perfil',
        'Aquí podrás consultar y modificar tus datos personales.',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: accentColor,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Pedidos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
