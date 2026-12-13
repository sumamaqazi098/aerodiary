import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import '../widgets/app_text_field.dart';
import '../widgets/section_title.dart';

/// Screen 8: settings (home airport, units, estimate values). Nothing is saved yet.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _home = TextEditingController(text: 'KHI');
  final TextEditingController _speed = TextEditingController(text: '800');
  String _unit = 'km';
  bool _showPrice = true;

  @override
  void dispose() {
    _home.dispose();
    _speed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppTextField(
            controller: _home,
            label: 'Home airport (code)',
            icon: Icons.home_outlined,
            textCapitalization: TextCapitalization.characters,
          ),
          const SectionTitle('Distance unit'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment<String>(value: 'km', label: Text('Kilometres')),
              ButtonSegment<String>(value: 'mi', label: Text('Miles')),
            ],
            selected: {_unit},
            onSelectionChanged: (s) => setState(() => _unit = s.first),
          ),
          const SectionTitle('Estimate values'),
          AppTextField(
            controller: _speed,
            label: 'Average flight speed (km/h)',
            icon: Icons.speed,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          const Text(
            'Flight time is an estimate worked out from this speed. You can change it any time.',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Show ticket price on cards', style: AppTextStyles.body),
            value: _showPrice,
            onChanged: (v) => setState(() => _showPrice = v),
          ),
          const SizedBox(height: 8),
          AppButton(
            label: 'Save settings',
            icon: Icons.check,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Settings saved (demo only)')),
            ),
          ),
          const SectionTitle('About'),
          const AppCard(
            child: Row(
              children: [
                Icon(Icons.flight),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'AeroDiary v0.2 (Assignment 2: user interface with dummy data)',
                    style: AppTextStyles.body,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
