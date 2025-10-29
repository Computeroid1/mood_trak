import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/mood_entry.dart';
import '../widgets/mood_card.dart';
import '../widgets/add_mood_sheet.dart';
import '../utils/mood_colors.dart';
import '../services/mood_service.dart';
import 'analytics_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MoodService _moodService = MoodService();

  void _addNewMood() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2a2a2a),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: AddMoodSheet(
          onAdd: (mood, tags) async {
            final entry = MoodEntry(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              dateTime: DateTime.now(),
              mood: mood,
              tags: tags,
            );
            await _moodService.addMood(entry);
          },
        ),
      ),
    );
  }

  void _editMood(MoodEntry entry) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2a2a2a),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: AddMoodSheet(
          initialMood: entry.mood,
          initialTags: entry.tags,
          onAdd: (mood, tags) async {
            final updatedEntry = entry.copyWith(mood: mood, tags: tags);
            await _moodService.updateMood(updatedEntry);
          },
        ),
      ),
    );
  }

  void _deleteMood(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2a2a2a),
        title: const Text('Delete Entry'),
        content: const Text('Are you sure you want to delete this mood entry?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              await _moodService.deleteMood(id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _goToAnalytics() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AnalyticsPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // CHANGE 4: Wrap with SafeArea to respect system UI
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'MoodTrak',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w300,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: Hive.box<MoodEntry>('moods').listenable(),
          builder: (context, Box<MoodEntry> box, _) {
            final moodEntries = _moodService.getAllMoods();

            if (moodEntries.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mood, size: 80, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'No mood entries yet',
                      style: TextStyle(color: Colors.grey, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Tap the + button to add your first mood',
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: moodEntries.length,
              itemBuilder: (context, index) {
                return MoodCard(
                  entry: moodEntries[index],
                  color: MoodColors.getMoodColor(moodEntries[index].mood),
                  onEdit: () => _editMood(moodEntries[index]),
                  onDelete: () => _deleteMood(moodEntries[index].id),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF2a2a2a),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(
                  Icons.home,
                  color: const Color(0xFF4ade80),
                  size: 30,
                ),
                onPressed: () {},
              ),
              FloatingActionButton(
                onPressed: _addNewMood,
                backgroundColor: const Color(0xFF4ade80),
                child: const Icon(Icons.add, color: Colors.black, size: 32),
              ),
              IconButton(
                icon: Icon(
                  Icons.bar_chart,
                  color: Colors.grey,
                  size: 30,
                ),
                onPressed: _goToAnalytics,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
