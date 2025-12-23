import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  final void Function(String id) onSelectScreen;

  const MainDrawer({super.key, required this.onSelectScreen});

  @override
  Widget build(BuildContext context) {
    final listTileItems = [
      {
        'icon': Icons.restaurant,
        'title': 'Meals',
      },
      {
        'icon': Icons.settings,
        'title': 'Filters',
      },
    ];

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryContainer,
                Theme.of(context).colorScheme.primaryContainer.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
            )),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 48),
                Text('Cooking Up!',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Theme.of(context).colorScheme.primary)),
              ],
            ),
          ),
          for (final listTile in listTileItems)
            ListTile(
              leading: Icon(
                listTile['icon'] as IconData,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              title: Text(
                listTile['title'] as String,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              onTap: () => onSelectScreen(listTile['title'].toString().toLowerCase()),
            ),
        ],
      ),
    );
  }
}
