import 'package:hive/hive.dart';

part 'mood_entry.g.dart';

@HiveType(typeId: 0)
class MoodEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime dateTime;

  @HiveField(2)
  final String mood;

  @HiveField(3)
  final List<String> tags;

  MoodEntry({
    required this.id,
    required this.dateTime,
    required this.mood,
    required this.tags,
  });

  String get formattedDate {
    final months = ['JANUARY', 'FEBRUARY', 'MARCH', 'APRIL', 'MAY', 'JUNE', 
                    'JULY', 'AUGUST', 'SEPTEMBER', 'OCTOBER', 'NOVEMBER', 'DECEMBER'];
    final days = ['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY'];
    return '${days[dateTime.weekday - 1]}, ${dateTime.day} ${months[dateTime.month - 1]}';
  }

  String get formattedTime {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  int get moodValue {
    switch (mood.toLowerCase()) {
      case 'very good':
        return 5;
      case 'good':
        return 4;
      case 'okay':
        return 3;
      case 'bad':
        return 2;
      case 'very bad':
        return 1;
      default:
        return 3;
    }
  }

  MoodEntry copyWith({
    String? id,
    DateTime? dateTime,
    String? mood,
    List<String>? tags,
  }) {
    return MoodEntry(
      id: id ?? this.id,
      dateTime: dateTime ?? this.dateTime,
      mood: mood ?? this.mood,
      tags: tags ?? this.tags,
    );
  }
}