import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/market_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/colors.dart';
import '../widgets/market_item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _filters = ['all', 'surge', 'crash'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MarketProvider>().fetchMarketItems(filter: _filters[_selectedIndex]);
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    context.read<MarketProvider>().setFilter(_filters[index]);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(height: 40, child: Image.asset('asset/logo.png')),
            ),
            const SizedBox(width: 12),
            Text(
              'SkinSpike',
              style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
            ),
          ],
        ),
        actions: [
          IconButton(icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode), onPressed: () => themeProvider.toggleTheme()),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.blue[700]!, Colors.blue[900]!]),
            ),
            child: Column(
              children: [
                Text(
                  'Discover significant price changes and trends',
                  style: TextStyle(fontSize: 16, color: Colors.white.withValues(alpha: 0.9)),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<MarketProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.error != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text('Error: ${provider.error}', style: const TextStyle(fontSize: 16), textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(onPressed: () => provider.refresh(), child: const Text('Retry')),
                      ],
                    ),
                  );
                }
                if (provider.items.isEmpty) {
                  return const Center(child: Text('No items found'));
                }
                return Column(
                  children: [
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async => provider.refresh(),
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          itemCount: provider.items.length,
                          itemBuilder: (context, index) {
                            return MarketItemCard(item: provider.items[index]);
                          },
                        ),
                      ),
                    ),
                    // Pagination Controls
                    if (provider.pagination != null)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[100],
                          border: Border(top: BorderSide(color: isDark ? Colors.grey[800]! : Colors.grey[300]!)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                              onPressed: provider.pagination!.hasPrevPage ? () => provider.previousPage() : null,
                              icon: const Icon(Icons.chevron_left),
                              label: const Text('Previous'),
                            ),
                            Text(
                              '${provider.pagination!.currentPage}  of  ${provider.pagination!.totalPages}',
                              style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                            ),
                            ElevatedButton.icon(
                              onPressed: provider.pagination!.hasNextPage ? () => provider.nextPage() : null,
                              icon: const Icon(Icons.chevron_right),
                              label: const Text('Next'),
                              iconAlignment: IconAlignment.end,
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.view_stream, color: CustomColors.gray),
            activeIcon: Icon(Icons.view_stream, color: CustomColors.blue),
            label: 'All Alerts',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.trending_up, color: CustomColors.gray),
            activeIcon: Icon(Icons.trending_up, color: CustomColors.green),
            label: 'Surge',
          ),
          const BottomNavigationBarItem(
            icon: const Icon(Icons.trending_up, color: CustomColors.gray),
            activeIcon: Icon(Icons.trending_down, color: CustomColors.red),
            label: 'Crash',
          ),
        ],
      ),
    );
  }
}
