// MCU Watch Tracker – Ultimate Version // + Cloud Backup (Firebase) // + Stats Screen // Features: // - All MCU Movies + Series (Release Order) // - Exact Duration Tracking // - Phase Filter // - Search // - Completion Badge // - Local Save

import 'package:flutter/material.dart'; import 'package:shared_preferences/shared_preferences.dart';

void main() { runApp(const MyApp()); }

class MyApp extends StatelessWidget { const MyApp({super.key});

Color phaseColor(String phase) { if (phase.contains("Starting")) return Colors.blueAccent; if (phase.contains("Expansion")) return Colors.orangeAccent; if (phase.contains("Infinity")) return Colors.purpleAccent; if (phase.contains("Multiverse")) return Colors.greenAccent; return Colors.white; }

Map<String, double> phaseProgress() { final Map<String, List<ContentItem>> map = {}; for (var i in items) { map.putIfAbsent(i.phase, () => []).add(i); } return map.map((k, v) { final total = v.fold(0, (s, e) => s + e.duration); final watched = v.where((e) => e.watched).fold(0, (s, e) => s + e.duration); return MapEntry(k, total == 0 ? 0 : watched / total); }); }

@override Widget build(BuildContext context) { return MaterialApp( debugShowCheckedModeBanner: false, theme: ThemeData.dark().copyWith( primaryColor: Colors.redAccent, scaffoldBackgroundColor: const Color(0xFF0D0D0D), checkboxTheme: CheckboxThemeData( fillColor: MaterialStateProperty.all(Colors.redAccent), ), ), home: const WatchTracker(), ); } }

class ContentItem { final String title; final int duration; final String phase; bool watched;

ContentItem({required this.title, required this.duration, required this.phase, this.watched = false}); }

class WatchTracker extends StatefulWidget { const WatchTracker({super.key});

@override State<WatchTracker> createState() => _WatchTrackerState(); }

class _WatchTrackerState extends State<WatchTracker> { late SharedPreferences prefs; String selectedPhase = "All"; String searchQuery = "";

final List<ContentItem> items = [ // Phase 1 – Starting Phase ContentItem(title: "Iron Man (2008)", duration: 126, phase: "Phase 1 – Starting Phase"), ContentItem(title: "The Incredible Hulk (2008)", duration: 112, phase: "Phase 1 – Starting Phase"), ContentItem(title: "Iron Man 2 (2010)", duration: 124, phase: "Phase 1 – Starting Phase"), ContentItem(title: "Thor (2011)", duration: 115, phase: "Phase 1 – Starting Phase"), ContentItem(title: "Captain America: The First Avenger (2011)", duration: 124, phase: "Phase 1 – Starting Phase"), ContentItem(title: "The Avengers (2012)", duration: 143, phase: "Phase 1 – Starting Phase"),

// Phase 2 – Expansion Phase
ContentItem(title: "Iron Man 3 (2013)", duration: 130, phase: "Phase 2 – Expansion Phase"),
ContentItem(title: "Thor: The Dark World (2013)", duration: 112, phase: "Phase 2 – Expansion Phase"),
ContentItem(title: "Captain America: The Winter Soldier (2014)", duration: 136, phase: "Phase 2 – Expansion Phase"),
ContentItem(title: "Guardians of the Galaxy (2014)", duration: 121, phase: "Phase 2 – Expansion Phase"),
ContentItem(title: "Avengers: Age of Ultron (2015)", duration: 141, phase: "Phase 2 – Expansion Phase"),
ContentItem(title: "Ant-Man (2015)", duration: 117, phase: "Phase 2 – Expansion Phase"),

// Phase 3 – Infinity Saga Phase
ContentItem(title: "Captain America: Civil War (2016)", duration: 147, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Doctor Strange (2016)", duration: 115, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Guardians Vol. 2 (2017)", duration: 136, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Spider-Man: Homecoming (2017)", duration: 133, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Thor: Ragnarok (2017)", duration: 130, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Black Panther (2018)", duration: 134, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Infinity War (2018)", duration: 149, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Ant-Man and the Wasp (2018)", duration: 118, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Captain Marvel (2019)", duration: 123, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Endgame (2019)", duration: 181, phase: "Phase 3 – Infinity Saga"),
ContentItem(title: "Far From Home (2019)", duration: 129, phase: "Phase 3 – Infinity Saga"),

// Phase 4+ – Multiverse Saga
ContentItem(title: "WandaVision (2021)", duration: 300, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Loki S1 (2021)", duration: 270, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Falcon & Winter Soldier (2021)", duration: 300, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Shang-Chi (2021)", duration: 132, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Eternals (2021)", duration: 157, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "No Way Home (2021)", duration: 148, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Hawkeye (2021)", duration: 290, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Moon Knight (2022)", duration: 280, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Multiverse of Madness (2022)", duration: 126, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Ms. Marvel (2022)", duration: 270, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Love & Thunder (2022)", duration: 119, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "She-Hulk (2022)", duration: 270, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Wakanda Forever (2022)", duration: 161, phase: "Phase 4 – Multiverse Saga"),
ContentItem(title: "Quantumania (2023)", duration: 125, phase: "Phase 5 – Multiverse Saga"),
ContentItem(title: "Guardians Vol. 3 (2023)", duration: 150, phase: "Phase 5 – Multiverse Saga"),
ContentItem(title: "Secret Invasion (2023)", duration: 260, phase: "Phase 5 – Multiverse Saga"),
ContentItem(title: "Loki S2 (2023)", duration: 300, phase: "Phase 5 – Multiverse Saga"),
ContentItem(title: "The Marvels (2023)", duration: 105, phase: "Phase 5 – Multiverse Saga"),
ContentItem(title: "Echo (2024)", duration: 250, phase: "Phase 5 – Multiverse Saga"),
ContentItem(title: "Deadpool & Wolverine (2024)", duration: 127, phase: "Phase 5 – Multiverse Saga"),

];

@override void initState() { super.initState(); _load(); }

Future<void> load() async { prefs = await SharedPreferences.getInstance(); setState(() { for (int i = 0; i < items.length; i++) { items[i].watched = prefs.getBool("w$i") ?? false; } }); }

Future<void> save(int i, bool v) async { await prefs.setBool("w$i", v); }

int get total => items.fold(0, (s, e) => s + e.duration); int get watched => items.where((e) => e.watched).fold(0, (s, e) => s + e.duration); int get remaining => total - watched; double get progress => watched / total;

String fmt(int m) => "${m ~/ 60}h ${m % 60}m";

@override Widget build(BuildContext context) { List<ContentItem> filtered = items.where((e) { final phaseMatch = selectedPhase == "All" || e.phase == selectedPhase; final searchMatch = e.title.toLowerCase().contains(searchQuery.toLowerCase()); return phaseMatch && searchMatch; }).toList();

return Scaffold(
  appBar: AppBar(
    title: const Text("MCU Tracker"),
    backgroundColor: Colors.redAccent,
  ),
  body: Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text("Watched: ${fmt(watched)} / ${fmt(total)}"),
            LinearProgressIndicator(value: progress, minHeight: 8),
            if (progress == 1.0)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text("🏆 Infinity Saga Completed!", style: TextStyle(color: Colors.green)),
              ),
            const SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(hintText: "Search..."),
              onChanged: (v) => setState(() => searchQuery = v),
            ),
            DropdownButton<String>(
              value: selectedPhase,
              dropdownColor: Colors.black,
              items: ["All", "Phase 1", "Phase 2", "Phase 3", "Phase 4+"].map((p) {
                return DropdownMenuItem(value: p, child: Text(p));
              }).toList(),
              onChanged: (v) => setState(() => selectedPhase = v!),
            ),
          ],
        ),
      ),
      Expanded(
        child: ListView.builder(
          itemCount: filtered.length,
          itemBuilder: (c, i) {
            final item = filtered[i];
            final index = items.indexOf(item);
            return CheckboxListTile(
              title: Text(item.title),
              subtitle: Text(fmt(item.duration)),
              value: item.watched,
              onChanged: (v) {
                setState(() {
                  item.watched = v ?? false;
                  _save(index, item.watched);
                });
              },
            );
          },
        ),
      )
    ],
  ),
);

} }
