import 'package:flutter/material.dart';

class ArticlesScreen extends StatelessWidget {
  const ArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.refresh, color: Colors.pink),
                  const Text(
                    "Articles",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.search, color: Colors.black87),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                  child: Wrap(
                    spacing: 2,
                    runSpacing: 2,
                
                    // padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      // Section 1
                      _buildSectionHeader("Period & Menstruation"),
                      const SizedBox(height: 12),
                      _buildArticleRow([
                        _ArticleCard(
                          title: "Understanding Your Menstrual Cycle",
                          emoji: "💧",
                        ),
                        _ArticleCard(
                          title: "Menstruation Best Practices",
                          emoji: "📖",
                        ),
                      ]),
                      const SizedBox(height: 12),
                      _buildArticleRow([
                        _ArticleCard(
                          title: "Coping with PMS: Tips and Tricks",
                          emoji: "💡",
                        ),
                        _ArticleCard(
                          title: "Tracking Cycle: Why It Matters",
                          emoji: "📊",
                        ),
                      ]),
                
                      const SizedBox(height: 24),
                
                      // Section 2
                      _buildSectionHeader("Nutrition"),
                      const SizedBox(height: 12),
                      _buildArticleRow([
                        _ArticleCard(
                          title: "Foods That Support Hormonal Balance",
                          emoji: "🥑",
                        ),
                        _ArticleCard(
                          title: "How to Beat Cravings",
                          emoji: "🍫",
                        ),
                      ]),
                      const SizedBox(height: 12),
                      _buildArticleRow([
                        _ArticleCard(
                          title: "Essential Vitamins for Women",
                          emoji: "💊",
                        ),
                        _ArticleCard(
                          title: "Healthy Hydration Tips",
                          emoji: "💧",
                        ),
                      ]),










                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "View All",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.pink.shade400,
          ),
        ),
      ],
    );
  }

  Widget _buildArticleRow(List<Widget> children) {
    return Row(
      children: [
        Expanded(child: children[0]),
        const SizedBox(width: 12),
        Expanded(child: children[1]),
      ],
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final String title;
  final String emoji;

  const _ArticleCard({
    required this.title,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,


      padding:  EdgeInsets.symmetric(vertical: 10,horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pinkAccent.withOpacity(.5),width: 1)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Text(
                title,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
           SizedBox(width: 6),
          Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 28),
            ),
          ),
        ],
      ),
    );
  }
}
