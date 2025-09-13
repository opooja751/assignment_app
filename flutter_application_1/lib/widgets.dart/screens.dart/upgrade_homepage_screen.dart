import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets.dart/custom_button.dart';
import 'package:flutter_application_1/widgets.dart/custom_card.dart';
import 'package:flutter_application_1/widgets.dart/header_bar.dart';

class UpgradeHomepageScreen extends StatelessWidget {
  const UpgradeHomepageScreen({super.key});

  void _choosePlan(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Plan selected! Enjoy your upgrades.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          const HeaderBar(title: 'Upgrade'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                CardTile(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upgrade Your Account',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Get access to premium features and priority support.',
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: const [
                          Expanded(child: Text('Standard: \$5 / month')),
                          Expanded(
                            child: Text(
                              'Pro: \$15 / month',
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        label: 'Choose Plan',
                        onTap: () => _choosePlan(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CardTile(
                  child: Column(
                    children: const [
                      ListTile(
                        title: Text('Why upgrade'),
                        subtitle: Text(
                          'Faster uploads, more storage, analytics.',
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'FAQ: \nHow do I cancel? You can cancel anytime from settings.',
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
