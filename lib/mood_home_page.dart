import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';

class MoodHomePage extends StatefulWidget {
  const MoodHomePage({super.key});

  @override
  State<MoodHomePage> createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  @override
  Widget build(BuildContext context) {

    String selectedEmoji = "🙂";
    String selectedMood = "Feeling okay";

    final List<Map<String, String>> moods = [
      {"emoji": "😀", "mood": "Happy"},
      {"emoji": "😢", "mood": "Sad"},
      {"emoji": "😡", "mood": "Angry"},
      {"emoji": "😴", "mood": "Tired"},
      {"emoji": "🤩", "mood": "Excited"},
      {"emoji": "😌", "mood": "Calm"},
    ];


    void updateMood(String emoji, String mood) {
      setState(() {
        selectedEmoji = emoji;
        selectedMood = mood;
      });
    }

    return Scaffold(
      backgroundColor: Colors.purple.shade50, 
      appBar: AppBar(title: Text("Emoji Mood Tracker"), centerTitle: true),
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
                          color: Colors.black.withAlpha(25), 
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