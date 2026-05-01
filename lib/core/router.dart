import 'package:go_router/go_router.dart';
import '../features/inventory/screens/inventory_list_screen.dart';
import '../features/inventory/screens/item_detail_screen.dart';
import '../features/inventory/screens/item_form_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const InventoryListScreen(),
    ),
    GoRoute(
      path: '/item/new',
      builder: (context, state) => const ItemFormScreen(),
    ),
    GoRoute(
      path: '/item/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ItemDetailScreen(itemKey: id);
      },
      routes: [
        GoRoute(
          path: 'edit',
          builder: (context, state) {
            final id = int.parse(state.pathParameters['id']!);
            return ItemFormScreen(itemKey: id);
          },
        ),
      ],
    ),
  ],
);
