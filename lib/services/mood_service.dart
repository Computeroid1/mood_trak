import 'package:hive/hive.dart';
import '../models/mood_entry.dart';

class MoodService {
  static const String _boxName = 'moods';

  // Get the Hive box
  Box<MoodEntry> _getBox() => Hive.box<MoodEntry>(_boxName);

  // Get all mood entries
  List<MoodEntry> getAllMoods() {
    return _getBox().values.toList()
      ..sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  // Add a new mood entry
  Future<void> addMood(MoodEntry entry) async {
    await _getBox().put(entry.id, entry);
  }

  // Update an existing mood entry
  Future<void> updateMood(MoodEntry entry) async {
    await _getBox().put(entry.id, entry);
  }

  // Delete a mood entry
  Future<void> deleteMood(String id) async {
    await _getBox().delete(id);
  }

  // Get mood by ID
  MoodEntry? getMoodById(String id) {
    return _getBox().get(id);
  }

  // Get moods for a specific month
  List<MoodEntry> getMoodsForMonth(DateTime month) {
    return getAllMoods().where((entry) {
      return entry.dateTime.year == month.year && 
             entry.dateTime.month == month.month;
    }).toList();
  }

  // Clear all moods (for testing)
  Future<void> clearAllMoods() async {
    await _getBox().clear();
  }
}