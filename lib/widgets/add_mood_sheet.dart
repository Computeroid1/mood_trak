import 'package:flutter/material.dart';

class AddMoodSheet extends StatefulWidget {
  final Function(String mood, List<String> tags) onAdd;
  final String? initialMood;
  final List<String>? initialTags;

  const AddMoodSheet({
    super.key,
    required this.onAdd,
    this.initialMood,
    this.initialTags,
  });

  @override
  State<AddMoodSheet> createState() => _AddMoodSheetState();
}

class _AddMoodSheetState extends State<AddMoodSheet> {
  late String selectedMood;
  final List<String> moods = ['very good', 'good', 'okay', 'bad', 'very bad'];
  late List<String> selectedTags;
  final List<String> availableTags = [
    'happy',
    'sad',
    'anxious',
    'calm',
    'excited',
    'tired',
    'energetic',
    'stressed',
  ];
  final TextEditingController _customTagController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedMood = widget.initialMood ?? 'good';
    selectedTags = widget.initialTags != null 
        ? List.from(widget.initialTags!) 
        : [];
  }

  @override
  void dispose() {
    _customTagController.dispose();
    super.dispose();
  }

  void _addCustomTag() {
    final customTag = _customTagController.text.trim().toLowerCase();
    if (customTag.isNotEmpty && !selectedTags.contains(customTag)) {
      setState(() {
        selectedTags.add(customTag);
        _customTagController.clear();
      });
    }
  }

  void _removeTag(String tag) {
    setState(() {
      selectedTags.remove(tag);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.initialMood != null ? 'Edit Your Mood' : 'How are you feeling?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              children: moods.map((mood) {
                return ChoiceChip(
                  label: Text(mood),
                  selected: selectedMood == mood,
                  onSelected: (selected) {
                    setState(() {
                      selectedMood = mood;
                    });
                  },
                  selectedColor: const Color(0xFF4ade80),
                  backgroundColor: const Color(0xFF3a3a3a),
                  labelStyle: TextStyle(
                    color: selectedMood == mood ? Colors.black : Colors.white,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Add tags (optional)',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            
            // Predefined tags
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: availableTags.map((tag) {
                return FilterChip(
                  label: Text(tag),
                  selected: selectedTags.contains(tag),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedTags.add(tag);
                      } else {
                        selectedTags.remove(tag);
                      }
                    });
                  },
                  selectedColor: const Color(0xFF4ade80).withOpacity(0.3),
                  checkmarkColor: const Color(0xFF4ade80),
                );
              }).toList(),
            ),
            
            const SizedBox(height: 16),
            
            // Custom tag input
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _customTagController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Add custom tag...',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: const Color(0xFF3a3a3a),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onSubmitted: (_) => _addCustomTag(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _addCustomTag,
                  icon: const Icon(Icons.add_circle, color: Color(0xFF4ade80)),
                  iconSize: 32,
                ),
              ],
            ),
            
            // Selected tags display
            if (selectedTags.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                'Selected tags:',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: selectedTags.map((tag) {
                  return Chip(
                    label: Text(tag),
                    backgroundColor: const Color(0xFF4ade80).withOpacity(0.3),
                    deleteIcon: const Icon(Icons.close, size: 18),
                    onDeleted: () => _removeTag(tag),
                    labelStyle: const TextStyle(color: Colors.white),
                  );
                }).toList(),
              ),
            ],
            
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  widget.onAdd(selectedMood, selectedTags.isEmpty ? ['no tags'] : selectedTags);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4ade80),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  widget.initialMood != null ? 'Update Mood' : 'Save Mood',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}