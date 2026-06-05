import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';

class MoodHomePage extends StatefulWidget {
  const MoodHomePage({super.key});

  @override
  State<MoodHomePage> createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  String selectedEmoji = "🙂";
  String selectedMood = "Feeling okay";
  Color selectedColor = Colors.purple.shade50;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> moods = [
      {"emoji": "😀", "mood": "Happy"},
      {"emoji": "😢", "mood": "Sad"},
      {"emoji": "😡", "mood": "Angry"},
      {"emoji": "😴", "mood": "Tired"},
      {"emoji": "🤩", "mood": "Excited"},
      {"emoji": "😌", "mood": "Calm"},
    ];

    final Map<String, Color> moodColors = {
      "Happy": Colors.lightGreen, 
      "Sad": Colors.grey, 
      "Angry": Colors.red.shade300, 
      "Tired": Colors.blueGrey, 
      "Excited": Colors.cyanAccent, 
      "Calm": Colors.lightBlueAccent
    };

    void updateMood(String emoji, String mood) {
      print("Selected Mood: $mood");
      print("Selected Emoji: $emoji");
      setState(() {
        selectedEmoji = emoji;
        selectedMood = mood;
        selectedColor = moodColors[mood]!;
      });
    }

    return Scaffold(
      backgroundColor: selectedColor, 
      appBar: AppBar(
        title: Text(
          "Emoji Mood Tracker", 
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ), 
        centerTitle: true,
      ),
      body:Padding(
        padding: EdgeInsets.all(24), 
        child: Column(
          children: [
            const SizedBox(height: 30), 
            Text(selectedEmoji, style: TextStyle(fontSize: 90)),
            const SizedBox(height: 10),
          Text(
            "I'm feeling $selectedMood",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          Text("Choose your mood", style: TextStyle(fontSize: 20)),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              itemCount: moods.length, 
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemBuilder: (context, index) {
                final mood = moods[index];
                return GestureDetector(
                  onTap: () {
                    updateMood(mood["emoji"]!, mood["mood"]!);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white, 
                      borderRadius: BorderRadius.circular(18), 
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(50), 
                          blurRadius: 8, 
                          offset: Offset(2, 4),
                        )
                      ]
                    ),
                    child: Center(
                      child: Text(mood["emoji"]!, style: TextStyle(fontSize: 40),)
                    )
                  ),
                );
              },
            )
          )]
        )
      )
    );
  }
}