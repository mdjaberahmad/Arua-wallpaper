import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/enums/wallpaper_category.dart';
import '../../../core/enums/wallpaper_type.dart';
import '../../../providers/favorites_provider.dart';
import '../../../providers/wallpaper_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/section_header.dart';
import '../../widgets/wallpaper_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'POPULAR';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 5,
      vsync: this,
      initialIndex: 0,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width < 600;
    final crossAxisCount = isMobile
        ? AppConstants.gridCrossAxisCountCompact
        : AppConstants.gridCrossAxisCountMedium;

    final searchQuery = _searchController.text.trim();
    List<String> displayedWallpapers = [];

    if (searchQuery.isNotEmpty) {
      displayedWallpapers =
          ref.read(wallpaperRepositoryProvider).search(searchQuery)
              .map((w) => w.id)
              .toList();
    } else {
      final category = _getSelectedCategory();
      if (category != null) {
        final wallpapers = ref.read(wallpaperByCategoryProvider(category));
        displayedWallpapers = wallpapers.map((w) => w.id).toList();
      } else {
        final wallpapers = ref.read(wallpaperListProvider);
        displayedWallpapers = wallpapers.map((w) => w.id).toList();
      }
    }

    if (_selectedFilter == 'POPULAR') {
      final popular = ref.read(popularWallpapersProvider);
      displayedWallpapers = popular
          .where((w) => displayedWallpapers.contains(w.id))
          .map((w) => w.id)
          .toList();
    }

    final featured = ref.read(featuredWallpapersProvider);
    final football = ref.read(footballWallpapersProvider);

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        toolbarHeight: kToolbarHeight,
        title: Text(
          'Aura Wallpapers',
          style: AppTextStyles.headlineMedium,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => context.push('/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Discover Premium Wallpapers',
                    style: AppTextStyles.displayMedium,
                  ),
                  const SizedBox(height: 16),
                  _buildSearchField(),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 52,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (int i = 0; i < 5; i++) ...[
                    CategoryChip(
                      category: _getTabCategory(i),
                      isSelected: _tabController.index == i,
                      isMainTab: true,
                      onTap: () {
                        _tabController.animateTo(i);
                        setState(() => _searchController.clear());
                      },
                    ),
                    if (i < 4) const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filter By',
                    style: AppTextStyles.bodyMedium,
                  ),
                  SizedBox(
                    height: 32,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      children: [
                        _buildFilterChip('POPULAR'),
                        const SizedBox(width: 8),
                        _buildFilterChip('PREMIUM'),
                        const SizedBox(width: 8),
                        _buildFilterChip('NEW'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (featured.isNotEmpty && _tabController.index == 0)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SectionHeader(
                      title: 'Featured',
                      actionLabel: 'See All',
                      onAction: () {},
                    ),
                  ),
                ],
              ),
            ),
          if (featured.isNotEmpty && _tabController.index == 0)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: featured.take(4).length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final wallpaper = featured[index];
                    return SizedBox(
                      width: 160,
                      child: _buildWallpaperCard(wallpaper),
                    );
                  },
                ),
              ),
            ),
          if (football.isNotEmpty && _tabController.index == 0)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SectionHeader(
                      title: 'Football Live Wallpapers',
                      actionLabel: 'Explore',
                      onAction: () {},
                    ),
                  ),
                ],
              ),
            ),
          if (football.isNotEmpty && _tabController.index == 0)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: football.take(4).length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final wallpaper = football[index];
                    return SizedBox(
                      width: 160,
                      child: _buildWallpaperCard(wallpaper),
                    );
                  },
                ),
              ),
            ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: SectionHeader(
                title: 'All Wallpapers',
                padding: EdgeInsets.zero,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index >= displayedWallpapers.length) {
                    return const SizedBox.shrink();
                  }
                  final wallpaperId = displayedWallpapers[index];
                  final wallpaper =
                      ref.read(wallpaperByIdProvider(wallpaperId));
                  if (wallpaper == null) {
                    return const SizedBox.shrink();
                  }
                  return _buildWallpaperCard(wallpaper);
                },
                childCount: displayedWallpapers.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 32),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      style: AppTextStyles.bodyMedium,
      decoration: InputDecoration(
        hintText: 'Search wallpapers...',
        hintStyle: AppTextStyles.bodySmall,
        prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        suffixIcon: _searchController.text.isNotEmpty
            ? GestureDetector(
                onTap: () {
                  _searchController.clear();
                  setState(() {});
                },
                child: const Icon(Icons.clear, color: AppColors.textSecondary),
              )
            : null,
        filled: true,
        fillColor: AppColors.darkCardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderColor, width: 0.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderColor, width: 0.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.goldAccent, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.goldAccent : AppColors.darkCardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.borderColor,
            width: 0.5,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: isSelected ? AppColors.premiumBadgeText : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildWallpaperCard(dynamic wallpaper) {
    final favorites = ref.watch(favoritesProvider);

    return favorites.maybeWhen(
      data: (favSet) {
        final isFav = favSet.contains(wallpaper.id);
        return WallpaperCard(
          wallpaper: wallpaper,
          isFavorited: isFav,
          onTap: () => context.push('/detail/${wallpaper.id}'),
          onFavoriteTap: () {
            ref.read(favoritesProvider.notifier).toggleFavorite(wallpaper.id);
          },
        );
      },
      loading: () => const Center(child: SizedBox.shrink()),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  WallpaperCategory _getSelectedCategory() {
    return _getTabCategory(_tabController.index);
  }

  WallpaperCategory _getTabCategory(int index) {
    const tabs = [
      WallpaperCategory.home,
      WallpaperCategory.exclusive,
      WallpaperCategory.parallax,
      WallpaperCategory.video,
      WallpaperCategory.aiArt,
    ];
    if (index < tabs.length) {
      return tabs[index];
    }
    return WallpaperCategory.home;
  }
}
