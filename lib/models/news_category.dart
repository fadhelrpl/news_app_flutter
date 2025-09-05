import 'package:flutter/material.dart';

class NewsCategory {
  final String id;
  final String name;
  final String displayName;
  final IconData icon;

  NewsCategory({
    required this.id,
    required this.name,
    required this.displayName,
    required this.icon,
  });

  static List<NewsCategory> getAllCategories() {
    return [
      NewsCategory(
        id: 'general',
        name: 'general',
        displayName: 'general',
        icon: Icons.public,
      ),
      NewsCategory(
        id: 'business',
        name: 'business',
        displayName: 'business',
        icon: Icons.business,
      ),
      NewsCategory(
        id: 'entertainment',
        name: 'entertainment',
        displayName: 'entertainment',
        icon: Icons.movie,
      ),
      NewsCategory(
        id: 'health',
        name: 'health',
        displayName: 'health',
        icon: Icons.health_and_safety,
      ),
      NewsCategory(
        id: 'science',
        name: 'science',
        displayName: 'science',
        icon: Icons.science,
      ),
      NewsCategory(
        id: 'sports',
        name: 'sports',
        displayName: 'sports',
        icon: Icons.sports_soccer,
      ),
      NewsCategory(
        id: 'technology',
        name: 'technology',
        displayName: 'technology',
        icon: Icons.computer,
      ),
    ];
  }
}
