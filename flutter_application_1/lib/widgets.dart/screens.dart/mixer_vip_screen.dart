import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets.dart/custom_button.dart';
import 'package:flutter_application_1/widgets.dart/custom_card.dart';
import 'package:flutter_application_1/widgets.dart/header_bar.dart';

class MixerVipScreen extends StatelessWidget {
  const MixerVipScreen({super.key});

  void _activateVip(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("VIP Activated! Enjoy exclusive content.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isNarrow = w < 420;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          const HeaderBar(title: 'Mixer VIP'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                CardTile(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'VIP Access',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Unlock exclusive presets and VIP-only samples.',
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        label: 'Activate VIP',
                        width: isNarrow ? double.infinity : 200,
                        onTap: () => _activateVip(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CardTile(
                  child: Column(
                    children: const [
                      ListTile(
                        leading: Icon(Icons.check),
                        title: Text('Exclusive Presets'),
                      ),
                      ListTile(
                        leading: Icon(Icons.check),
                        title: Text('VIP Samples'),
                      ),
                      ListTile(
                        leading: Icon(Icons.check),
                        title: Text('Priority Support'),
                      ),
                    ],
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
