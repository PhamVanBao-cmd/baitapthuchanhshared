import 'package:flutter/material.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool sound = false;
  bool autoSave = false;
  int highScore = 3500;
  double volume = 0.5;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await SettingsService.loadSettings();
    setState(() {
      sound = data['sound'];
      autoSave = data['autoSave'];
      highScore = data['highScore'];
      volume = data['volume'];
    });
  }

  void saveData() {
    SettingsService.saveSettings(
      sound: sound,
      highScore: highScore,
      autoSave: autoSave,
      volume: volume,
    );
  }

  Widget buildSwitchCard(String title, bool value, Function(bool) onChanged) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(fontSize: 16)),
        value: value,
        onChanged: (val) {
          setState(() {
            onChanged(val);
            saveData();
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cài đặt hệ thống"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildSwitchCard("🔊 Âm thanh", sound, (val) => sound = val),
          buildSwitchCard("💾 Tự động lưu", autoSave, (val) => autoSave = val),

          const SizedBox(height: 10),

          // High Score Card
          Card(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              title: const Text("🏆 Điểm cao nhất"),
              trailing: Text(
                "$highScore",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Volume Card
          Card(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              title: const Text("🎚 Âm lượng"),
              subtitle: Slider(
                value: volume,
                min: 0,
                max: 1,
                divisions: 10,
                label: volume.toStringAsFixed(1),
                onChanged: (val) {
                  setState(() {
                    volume = val;
                    saveData();
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}