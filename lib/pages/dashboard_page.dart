import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/login_page.dart';
import 'package:spice_and_pickle_nepal/theme/app_theme.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _categories = ['All', 'Spicy', 'Mild', 'Mixed'];
  static const _products = [
    _Product(
      name: 'Timur Chili Pickle',
      description: 'Smoky, bold & bright',
      category: 'Spicy',
      price: 450,
      image: 'assets/images/pickelsjar.png',
    ),
    _Product(
      name: 'Homestyle Gundruk',
      description: 'A Nepali classic',
      category: 'Mild',
      price: 380,
      image: 'assets/images/ingredents.png',
    ),
    _Product(
      name: 'Mixed Veg Achar',
      description: 'Crunch in every bite',
      category: 'Mixed',
      price: 400,
      image: 'assets/images/pickelscontainerjar.png',
    ),
    _Product(
      name: 'Lapsi Ko Achar',
      description: 'Sweet with a little kick',
      category: 'Mild',
      price: 420,
      image: 'assets/images/pickelsjar.png',
    ),
  ];

  int _selectedTab = 0;
  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<_Product> get _visibleProducts {
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesQuery = product.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openShop({String category = 'All'}) {
    setState(() {
      _selectedTab = 1;
      _selectedCategory = category;
    });
  }

  void _showAddedMessage(_Product product) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} added to your bag'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _buildSelectedPage()),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() => _selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront_rounded),
            label: 'Shop',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedPage() {
    switch (_selectedTab) {
      case 0:
        return _buildHome();
      case 1:
        return _buildShop();
      case 2:
        return _buildOrders();
      case 3:
        return _buildProfile();
      default:
        return _buildHome();
    }
  }

  Widget _buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'NAMASTE!',
                      style: TextStyle(
                        color: AppColors.chili,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.7,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Bring home the flavour.',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Shop pickles',
                onPressed: () => _openShop(),
                icon: const Icon(Icons.shopping_bag_outlined),
              ),
            ],
          ),
          const SizedBox(height: 22),
          _buildHeroCard(),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Find your favourite',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _openShop(),
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 104,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _categoryShortcut(
                  'Spicy',
                  Icons.local_fire_department_outlined,
                  AppColors.chili,
                ),
                _categoryShortcut('Mild', Icons.spa_outlined, AppColors.olive),
                _categoryShortcut(
                  'Mixed',
                  Icons.grain_rounded,
                  const Color(0xFFB77937),
                ),
                _categoryShortcut(
                  'All',
                  Icons.grid_view_rounded,
                  AppColors.olive,
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Loved by everyone',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _openShop(),
                child: const Text('Shop all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 254,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _products.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) => SizedBox(
                width: 174,
                child: _buildProductCard(_products[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Material(
      color: AppColors.olive,
      borderRadius: BorderRadius.circular(26),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openShop(),
        child: SizedBox(
          height: 186,
          child: Stack(
            children: [
              Positioned(
                right: -28,
                bottom: -34,
                child: Opacity(
                  opacity: .24,
                  child: Image.asset(
                    'assets/images/pickelsjar.png',
                    width: 190,
                    height: 190,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 22,
                left: 20,
                right: 88,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'SMALL BATCH, BIG FLAVOUR',
                      style: TextStyle(
                        color: Color(0xFFE3E8D5),
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Achar that tastes like home.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                left: 20,
                bottom: 18,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'SHOP NOW',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 15,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryShortcut(String label, IconData icon, Color color) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _openShop(category: label),
      child: SizedBox(
        width: 82,
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: color.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: color, size: 25),
            ),
            const SizedBox(height: 7),
            Text(
              label == 'All' ? 'Everything' : label,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShop() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'THE PICKLE SHOP',
                  style: TextStyle(
                    color: AppColors.chili,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'A jar for every craving.',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    hintText: 'Search pickles',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _categories.map((category) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(category),
                          selected: _selectedCategory == category,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _selectedCategory = category);
                            }
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${_visibleProducts.length} delicious finds',
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
        if (_visibleProducts.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No pickles match that search yet.')),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildProductCard(_visibleProducts[index]),
                childCount: _visibleProducts.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: .68,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProductCard(_Product product) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(product.image, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 9),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            product.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.muted, fontSize: 10),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Rs. ${product.price}',
                  style: const TextStyle(
                    color: AppColors.chili,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(
                height: 34,
                width: 38,
                child: IconButton.filled(
                  tooltip: 'Add ${product.name} to bag',
                  padding: EdgeInsets.zero,
                  onPressed: () => _showAddedMessage(product),
                  icon: const Icon(Icons.add_rounded, size: 19),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrders() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.oliveLight,
                borderRadius: BorderRadius.circular(32),
              ),
              child: const Icon(
                Icons.receipt_long_outlined,
                color: AppColors.olive,
                size: 42,
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Your orders',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(color: AppColors.ink, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your next favourite jar is just around the corner. '
              'Once you place an order, you can track it here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted, height: 1.5),
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: () => _openShop(),
              child: const Text('Find your favourite'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'YOUR LITTLE CORNER',
            style: TextStyle(
              color: AppColors.chili,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.6,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Your profile',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(color: AppColors.ink, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.oliveLight,
                  child: Icon(Icons.person_rounded, color: AppColors.olive),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good food, happy you!',
                        style: TextStyle(
                          color: AppColors.ink,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Sign in to save favorites and order with ease',
                        style: TextStyle(color: AppColors.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _profileAction(
            Icons.receipt_long_outlined,
            'Order history',
            () => setState(() => _selectedTab = 2),
          ),
          _profileAction(
            Icons.help_outline_rounded,
            'Help & support',
            () => _showInfoMessage('We are here to help.'),
          ),
          _profileAction(Icons.login_rounded, 'Sign in', () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          }),
        ],
      ),
    );
  }

  Widget _profileAction(IconData icon, String label, VoidCallback onTap) {
    return Card(
      color: AppColors.paper,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.olive),
        title: Text(
          label,
          style: const TextStyle(
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}

class _Product {
  const _Product({
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.image,
  });

  final String name;
  final String description;
  final String category;
  final int price;
  final String image;
}
