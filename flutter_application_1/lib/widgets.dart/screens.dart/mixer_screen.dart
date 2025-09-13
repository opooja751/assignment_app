import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets.dart/custom_button.dart';
import 'package:flutter_application_1/widgets.dart/custom_card.dart';
import 'package:flutter_application_1/widgets.dart/header_bar.dart';

class MixerScreen extends StatelessWidget {
  const MixerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Background gradient
        Container(
          height: size.height * 0.35,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6C5CE7), Color(0xFF00B894)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
        ),

        SafeArea(
          child: Column(
            children: [
              const HeaderBar(title: 'Mixer'),
              const SizedBox(height: 12),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Create Mix Card
                      CardTile(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Create Mix',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Combine sounds, adjust volumes, and export your mix.',
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: const [
                                Icon(
                                  Icons.play_circle_fill,
                                  color: Colors.deepPurple,
                                ),
                                SizedBox(width: 8),
                                Text('Play demo'),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Two track cards
                      Row(
                        children: [
                          Expanded(
                            child: CardTile(
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: Center(child: Text('Track 1')),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CardTile(
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: Center(child: Text('Track 2')),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      // Export Button
                      PrimaryButton(
                        label: 'Export Mix',
                        onTap: () {
                          // Show a dialog when user presses Export
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text("Export Mix"),
                              content: const Text(
                                "Your mix has been exported successfully!",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
