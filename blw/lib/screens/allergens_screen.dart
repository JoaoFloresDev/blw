import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/food_log.dart';
import '../providers/food_log_provider.dart';
import '../l10n/app_localizations.dart';
import '../data/foods_data.dart';
import '../models/food.dart';
import 'food_detail_screen.dart';
import '../widgets/food_icon.dart';
import '../services/screen_view_observer.dart';

class AllergensScreen extends StatelessWidget {
  const AllergensScreen({super.key});

  String _getAgeName(BuildContext context, AgeGroup age) {
    final l10n = AppLocalizations.of(context);
    switch (age) {
      case AgeGroup.sixMonths:
        return l10n.sixMonths;
      case AgeGroup.sevenMonths:
        return l10n.sevenMonths;
      case AgeGroup.eightMonths:
        return l10n.eightMonths;
      case AgeGroup.nineMonths:
        return l10n.nineMonths;
      case AgeGroup.tenToTwelveMonths:
        return l10n.tenToTwelveMonths;
      case AgeGroup.afterOneYear:
        return l10n.afterOneYear;
      case AgeGroup.twoYears:
        return l10n.twoYears;
      case AgeGroup.fourYears:
        return l10n.fourYears;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Foods to delay or avoid (flavored yogurt, packaged biscuits...) are not
    // allergen-introduction foods.
    final allergenFoods =
        getAllergenFoods().where((food) => !food.isRestricted).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.allergenicFoods),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Image.asset(
              'assets/images/allergens_hero.png',
              width: 160,
              height: 160,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          _buildInfoCard(context, l10n),
          const SizedBox(height: 16),
          _buildIntroductionGuide(context, l10n),
          const SizedBox(height: 16),
          _buildMildSignsCard(l10n),
          const SizedBox(height: 16),
          _buildEmergencyCard(context, l10n),
          const SizedBox(height: 24),
          Text(
            l10n.allergenicFoods,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          ...allergenFoods.map((food) => _buildAllergenCard(context, food, l10n)),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, AppLocalizations l10n) {
    return Card(
      color: Colors.blue[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info, color: Colors.blue[700]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.whatAreAllergens,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.blue[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              l10n.get('safetyAllergensIntro'),
              style: TextStyle(
                color: Colors.blue[900],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.get('safetyAllergensDoctorFirst'),
              style: TextStyle(
                color: Colors.blue[900],
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroductionGuide(BuildContext context, AppLocalizations l10n) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.checklist, color: Colors.blue),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.howToIntroduce,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            for (final (index, step) in l10n.getList('safetyAllergensItem').indexed)
              _buildStep('${index + 1}', step),
          ],
        ),
      ),
    );
  }

  Widget _buildMildSignsCard(AppLocalizations l10n) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.visibility, color: Colors.orange[700]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.get('safetyAllergensMildTitle'),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              l10n.get('safetyAllergensMildText'),
              style: const TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyCard(BuildContext context, AppLocalizations l10n) {
    final isPortuguese = Localizations.localeOf(context).languageCode == 'pt';
    return Semantics(
      identifier: 'allergens.emergency',
      container: true,
      child: Card(
        color: Colors.red[50],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.red.shade200),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.emergency, color: Colors.red[700]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.get('safetyAllergensEmergencyTitle'),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.red[700],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                l10n.get('safetyAllergensEmergencyText'),
                style: TextStyle(
                  color: Colors.red[900],
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
              ),
              if (isPortuguese) ...[
                const SizedBox(height: 12),
                Semantics(
                  identifier: 'allergens.callEmergency',
                  button: true,
                  label: l10n.safetyCallEmergency,
                  child: CupertinoButton(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    minimumSize: const Size(44, 44),
                    color: Colors.red[600],
                    borderRadius: BorderRadius.circular(12),
                    onPressed: () => launchUrl(Uri(scheme: 'tel', path: '192')),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(CupertinoIcons.phone_fill, size: 18, color: Colors.white),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            l10n.safetyCallEmergency,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  color: Colors.blue[700],
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllergenCard(BuildContext context, Food food, AppLocalizations l10n) {
    final foodName = l10n.getFoodName(food.id);
    final allergenInfo = l10n.getFoodAllergenInfo(food.id);
    final displayAllergenInfo = allergenInfo.startsWith('allergen_')
        ? null
        : allergenInfo;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            settings: const RouteSettings(name: ScreenNames.foodDetail),
            builder: (_) => FoodDetailScreen(food: food),
          ),
        ),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: FoodIcon(food, size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          foodName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          food.minimumAge == AgeGroup.afterOneYear
                              ? l10n.fromOneYear
                              : l10n.fromAge(_getAgeName(context, food.minimumAge)),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                ],
              ),
              const SizedBox(height: 12),
              _buildExposureStatus(context, food, l10n),
              if (displayAllergenInfo != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber, size: 16, color: Colors.orange[700]),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          displayAllergenInfo,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.orange[900],
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExposureStatus(
      BuildContext context, Food food, AppLocalizations l10n) {
    final logs = context
        .watch<FoodLogProvider>()
        .logs
        .where((log) => log.foodId == food.id)
        .toList();

    if (logs.isEmpty) {
      return Row(
        children: [
          Icon(Icons.radio_button_unchecked, size: 16, color: Colors.grey[400]),
          const SizedBox(width: 6),
          Text(
            l10n.notIntroducedYet,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ],
      );
    }

    Reaction worst = Reaction.none;
    for (final log in logs) {
      if (log.reaction.index > worst.index) worst = log.reaction;
    }

    final hasReaction = worst != Reaction.none;
    final reactionLabel = switch (worst) {
      Reaction.none => l10n.noReaction,
      Reaction.mild => l10n.mildReaction,
      Reaction.moderate => l10n.moderateReaction,
      Reaction.severe => l10n.severeReaction,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: hasReaction ? Colors.red[50] : Colors.green[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(worst.icon, style: const TextStyle(fontSize: 13)),
          const SizedBox(width: 6),
          Text(
            '${l10n.timesOffered(logs.length)} · $reactionLabel',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: hasReaction ? Colors.red[700] : Colors.green[700],
            ),
          ),
        ],
      ),
    );
  }
}
