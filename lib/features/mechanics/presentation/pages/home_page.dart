import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:mechie_bro/features/mechanics/presentation/providers/mechanic_provider.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/mechanic_list_item.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/mechanic_map_view.dart';
import 'package:geolocator/geolocator.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool _isMapView = false;

  @override
  Widget build(BuildContext context) {
    // 1. Watch user location
    final locationAsyncValue = ref.watch(userLocationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MechieBro'),
        actions: [
          IconButton(
            icon: Icon(_isMapView ? Icons.list : Icons.map),
            onPressed: () {
              setState(() {
                _isMapView = !_isMapView;
              });
            },
            tooltip: _isMapView ? 'Show List' : 'Show Map',
          ),
        ],
      ),
      body: locationAsyncValue.when(
        data: (position) {
          // 2. Fetch mechanics once location is available
          return _MechanicsContent(
            position: position,
            isMapView: _isMapView,
          );
        },
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: AppTheme.primaryColor),
              SizedBox(height: 16),
              Text("Locating you..."),
            ],
          ),
        ),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_off, size: 48, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    ref.refresh(userLocationProvider);
                  },
                  child: const Text('Retry Location'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MechanicsContent extends ConsumerWidget {
  final Position position;
  final bool isMapView;

  const _MechanicsContent({
    required this.position,
    required this.isMapView,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mechanicsAsyncValue = ref.watch(nearbyMechanicsProvider(position));

    return mechanicsAsyncValue.when(
      data: (mechanics) {
        if (mechanics.isEmpty) {
          return const Center(child: Text('No mechanics found nearby.'));
        }

        if (isMapView) {
          return MechanicMapView(
            mechanics: mechanics,
            initialLat: position.latitude,
            initialLng: position.longitude,
          );
        }

        return ListView.builder(
          itemCount: mechanics.length,
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          itemBuilder: (context, index) {
            final mechanic = mechanics[index];
            return MechanicListItem(mechanic: mechanic);
          },
        );
      },
      loading: () => const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppTheme.primaryColor),
            SizedBox(height: 16),
            Text("Finding nearby mechanics..."),
          ],
        ),
      ),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            const Text('Failed to load mechanics'),
            Text(error.toString(), style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => ref.refresh(nearbyMechanicsProvider(position)),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
