import 'package:hive_flutter/hive_flutter.dart';
import '../models/equipment_model.dart';
import '../core/constants.dart';

// ─────────────────────────────────────────────
//  HIVE STORAGE SERVICE
// ─────────────────────────────────────────────
class StorageService {
  static Box<EquipmentModel>? _box;

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(EquipmentModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(EquipmentStatusAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(EquipmentTypeAdapter());
    }

    _box = await Hive.openBox<EquipmentModel>(AppConstants.hiveBoxName);
  }

  static Box<EquipmentModel> get box {
    if (_box == null) throw Exception('StorageService not initialized');
    return _box!;
  }

  // Save all equipment list
  static Future<void> saveEquipmentList(List<EquipmentModel> items) async {
    final box = StorageService.box;
    await box.clear();
    final map = {for (var e in items) e.id: e};
    await box.putAll(map);
  }

  // Save single equipment
  static Future<void> saveEquipment(EquipmentModel equipment) async {
    await box.put(equipment.id, equipment);
  }

  // Load all equipment
  static List<EquipmentModel>? loadEquipmentList() {
    final box = StorageService.box;
    if (box.isEmpty) return null;
    return box.values.toList();
  }

  // Clear all
  static Future<void> clear() async {
    await box.clear();
  }
}