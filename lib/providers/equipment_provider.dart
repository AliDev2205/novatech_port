import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/equipment_model.dart';
import '../storage/storage_service.dart';
import '../services/notification_service.dart';

// ─────────────────────────────────────────────
//  DEFAULT EQUIPMENT DATA
// ─────────────────────────────────────────────
List<EquipmentModel> _defaultEquipment() => [
      EquipmentModel(
        id: 'sts-001',
        name: 'STS Crane #1',
        status: EquipmentStatus.available,
        type: EquipmentType.stsCrane,
        location: 'Quai Nord – Zone A',
        lastUpdated: DateTime.now(),
      ),
      EquipmentModel(
        id: 'sts-002',
        name: 'STS Crane #2',
        status: EquipmentStatus.maintenance,
        type: EquipmentType.stsCrane,
        location: 'Quai Nord – Zone B',
        lastUpdated: DateTime.now(),
      ),
      EquipmentModel(
        id: 'rtg-001',
        name: 'RTG Alpha',
        status: EquipmentStatus.available,
        type: EquipmentType.rtg,
        location: 'Yard – Bloc 1',
        lastUpdated: DateTime.now(),
      ),
      EquipmentModel(
        id: 'rtg-002',
        name: 'RTG Beta',
        status: EquipmentStatus.available,
        type: EquipmentType.rtg,
        location: 'Yard – Bloc 2',
        lastUpdated: DateTime.now(),
      ),
      EquipmentModel(
        id: 'fk-001',
        name: 'Forklift F-01',
        status: EquipmentStatus.breakdown,
        type: EquipmentType.forklift,
        location: 'Entrepôt – Zone 3',
        lastUpdated: DateTime.now(),
      ),
      EquipmentModel(
        id: 'fk-002',
        name: 'Forklift F-02',
        status: EquipmentStatus.available,
        type: EquipmentType.forklift,
        location: 'Entrepôt – Zone 4',
        lastUpdated: DateTime.now(),
      ),
    ];

// ─────────────────────────────────────────────
//  EQUIPMENT NOTIFIER
// ─────────────────────────────────────────────
class EquipmentNotifier extends StateNotifier<List<EquipmentModel>> {
  EquipmentNotifier() : super([]) {
    _loadData();
  }

  void _loadData() {
    final stored = StorageService.loadEquipmentList();
    if (stored != null && stored.isNotEmpty) {
      state = stored;
    } else {
      state = _defaultEquipment();
      _persist();
    }
  }

  Future<void> cycleStatus(String equipmentId) async {
    final updated = state.map((eq) {
      if (eq.id == equipmentId) {
        final newStatus = eq.status.next;
        final updatedEq = eq.copyWith(
          status: newStatus,
          lastUpdated: DateTime.now(),
          statusChangesCount: eq.statusChangesCount + 1,
        );

        // Trigger notification for critical states
        _handleNotification(updatedEq);
        return updatedEq;
      }
      return eq;
    }).toList();

    state = updated;
    await _persist();
  }

  Future<void> setStatus(String equipmentId, EquipmentStatus newStatus) async {
    final updated = state.map((eq) {
      if (eq.id == equipmentId) {
        final updatedEq = eq.copyWith(
          status: newStatus,
          lastUpdated: DateTime.now(),
          statusChangesCount: eq.statusChangesCount + 1,
        );
        _handleNotification(updatedEq);
        return updatedEq;
      }
      return eq;
    }).toList();

    state = updated;
    await _persist();
  }

  void _handleNotification(EquipmentModel equipment) {
    switch (equipment.status) {
      case EquipmentStatus.breakdown:
        NotificationService.showBreakdownAlert(equipment);
        break;
      case EquipmentStatus.maintenance:
        NotificationService.showMaintenanceAlert(equipment);
        break;
      default:
        break;
    }
  }

  Future<void> _persist() async {
    await StorageService.saveEquipmentList(state);
  }

  // Stats
  int get totalCount => state.length;
  int get availableCount =>
      state.where((e) => e.status == EquipmentStatus.available).length;
  int get maintenanceCount =>
      state.where((e) => e.status == EquipmentStatus.maintenance).length;
  int get breakdownCount =>
      state.where((e) => e.status == EquipmentStatus.breakdown).length;

  double get availabilityRate =>
      totalCount > 0 ? availableCount / totalCount : 0.0;
}

// ─────────────────────────────────────────────
//  PROVIDERS
// ─────────────────────────────────────────────
final equipmentProvider =
    StateNotifierProvider<EquipmentNotifier, List<EquipmentModel>>(
  (ref) => EquipmentNotifier(),
);

// Stats providers
final totalCountProvider = Provider<int>((ref) {
  return ref.watch(equipmentProvider).length;
});

final availableCountProvider = Provider<int>((ref) {
  return ref
      .watch(equipmentProvider)
      .where((e) => e.status == EquipmentStatus.available)
      .length;
});

final maintenanceCountProvider = Provider<int>((ref) {
  return ref
      .watch(equipmentProvider)
      .where((e) => e.status == EquipmentStatus.maintenance)
      .length;
});

final breakdownCountProvider = Provider<int>((ref) {
  return ref
      .watch(equipmentProvider)
      .where((e) => e.status == EquipmentStatus.breakdown)
      .length;
});

final availabilityRateProvider = Provider<double>((ref) {
  final total = ref.watch(totalCountProvider);
  final available = ref.watch(availableCountProvider);
  return total > 0 ? available / total : 0.0;
});