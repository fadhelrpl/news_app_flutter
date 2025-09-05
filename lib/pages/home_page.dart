import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/news_card.dart';
import '../widgets/category_chips.dart';
import '../widgets/news_carousel.dart';
import 'favorites_page.dart';

class HomePage extends StatelessWidget {
  final NewsController newsController = Get.put(NewsController());
  final ThemeController themeController = Get.find<ThemeController>();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(160),
        child: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          title: Text(
            "Breaking News",
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
              visualDensity: VisualDensity.compact,
              icon: Icon(
                Icons.favorite,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FavoritesPage()),
                );
              },
            ),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
              visualDensity: VisualDensity.compact,
              icon: Obx(
                () => Icon(
                  themeController.isDarkMode.value
                      ? Icons.dark_mode
                      : Icons.light_mode,
                  color: themeController.isDarkMode.value
                      ? Colors.blue
                      : Colors.orange,
                ),
              ),
              onPressed: () => themeController.toggleTheme(),
            ),
            const SizedBox(width: 17),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0),
            child: Column(
              children: [
                const SizedBox(height: 8),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: themeController.searchBarBg,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              final value = searchController.text;
                              if (value.isNotEmpty) {
                                newsController.searchNews(value);
                              } else {
                                newsController.clearSearch();
                              }
                            },
                            child: Icon(
                              Icons.search,
                              size: 22,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 8),

                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: const InputDecoration(
                                hintText: "Find Interesting news...",
                                border: InputBorder.none,
                                isCollapsed: true,
                              ),
                              onSubmitted: (value) {
                                if (value.isNotEmpty) {
                                  newsController.searchNews(value);
                                } else {
                                  newsController.clearSearch();
                                }
                              },
                            ),
                          ),

                          Obx(() {
                            if (!newsController.showClear.value) {
                              return const SizedBox.shrink();
                            }
                            return GestureDetector(
                              onTap: () {
                                searchController.clear();
                                newsController.clearSearch();
                              },
                              child: const Icon(Icons.clear, size: 22),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
                CategoryChips(),
              ],
            ),
          ),
        ),
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          newsController.refreshNews();
        },
        child: Obx(() {
          if (newsController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (newsController.errorMessage.isNotEmpty) {
            return Center(
              child: Text(
                newsController.errorMessage.value,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
            );
          }

          return SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title section
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, top: 10),
                  child: Text(
                    newsController.searchQuery.value.isNotEmpty
                        ? 'Search Results for "${newsController.searchQuery.value}"'
                        : "Breaking News",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                if (newsController.searchQuery.value.isEmpty) ...[
                  NewsCarousel(),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 16.0,
                      top: 23,
                      bottom: 2,
                    ),
                    child: Text(
                      "Latest News",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],

                if (newsController.searchQuery.value.isNotEmpty &&
                    newsController.articles.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        children: [
                          Icon(Icons.search_off, size: 64, color: Colors.grey),
                          const SizedBox(height: 16),
                          Text(
                            'No results found for "${newsController.searchQuery.value}"',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: newsController.articles.length,
                    itemBuilder: (context, index) {
                      return NewsCard(article: newsController.articles[index]);
                    },
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
