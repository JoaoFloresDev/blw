import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../services/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _appVersion = '';
  String _buildNumber = '';
  bool _notificationsEnabled = false;
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
    _loadNotificationSettings();
  }

  Future<void> _loadAppInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _appVersion = packageInfo.version;
        _buildNumber = packageInfo.buildNumber;
      });
    }
  }

  Future<void> _loadNotificationSettings() async {
    final enabled = await _notificationService.areNotificationsEnabled();
    if (mounted) {
      setState(() {
        _notificationsEnabled = enabled;
      });
    }
  }

  Future<void> _toggleNotifications(bool value) async {
    HapticFeedback.selectionClick();
    if (value) {
      final granted = await _notificationService.requestPermission();
      if (granted) {
        await _notificationService.setNotificationsEnabled(true);
        if (mounted) {
          setState(() => _notificationsEnabled = true);
        }
      }
    } else {
      await _notificationService.setNotificationsEnabled(false);
      if (mounted) {
        setState(() => _notificationsEnabled = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Large title header
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          CupertinoIcons.back,
                          color: AppColors.primary,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      l10n.get('settings'),
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Settings content
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // General Section
                _buildSectionHeader(l10n.get('settingsGeneral')),
                const SizedBox(height: 8),
                _buildSettingsCard([
                  _buildSettingsTile(
                    icon: CupertinoIcons.globe,
                    iconColor: const Color(0xFF007AFF),
                    title: l10n.get('language'),
                    subtitle: _getCurrentLanguageName(context),
                    onTap: () => _showLanguageSelector(context),
                  ),
                  _buildDivider(),
                  _buildNotificationsTile(l10n),
                ]),

                const SizedBox(height: 24),

                // Support Section
                _buildSectionHeader(l10n.get('settingsSupport')),
                const SizedBox(height: 8),
                _buildSettingsCard([
                  _buildSettingsTile(
                    icon: CupertinoIcons.star_fill,
                    iconColor: const Color(0xFFFF9500),
                    title: l10n.get('rateApp'),
                    subtitle: l10n.get('rateAppSubtitle'),
                    onTap: () => _rateApp(),
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    icon: CupertinoIcons.share,
                    iconColor: const Color(0xFF34C759),
                    title: l10n.get('shareApp'),
                    subtitle: l10n.get('shareAppSubtitle'),
                    onTap: () => _shareApp(l10n),
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    icon: CupertinoIcons.mail_solid,
                    iconColor: const Color(0xFF5856D6),
                    title: l10n.get('feedback'),
                    subtitle: l10n.get('feedbackSubtitle'),
                    onTap: () => _sendFeedback(),
                  ),
                ]),

                const SizedBox(height: 24),

                // Legal Section
                _buildSectionHeader(l10n.get('settingsLegal')),
                const SizedBox(height: 8),
                _buildSettingsCard([
                  _buildSettingsTile(
                    icon: CupertinoIcons.doc_text_fill,
                    iconColor: const Color(0xFF8E8E93),
                    title: l10n.get('privacyPolicy'),
                    onTap: () => _openPrivacyPolicy(),
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    icon: CupertinoIcons.doc_plaintext,
                    iconColor: const Color(0xFF8E8E93),
                    title: l10n.get('termsOfService'),
                    onTap: () => _openTermsOfService(),
                  ),
                ]),

                const SizedBox(height: 24),

                // App Info
                _buildSettingsCard([
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Center(
                            child: Text(
                              '🥕',
                              style: TextStyle(fontSize: 32),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'BLW Baby',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${l10n.get('version')} $_appVersion ($_buildNumber)',
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: AppColors.textSecondary,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),

                const SizedBox(height: 32),

                // Made with love
                Center(
                  child: Column(
                    children: [
                      Text(
                        l10n.get('madeWithLove'),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          letterSpacing: -0.1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'GambitStudio',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                          letterSpacing: -0.1,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                      letterSpacing: -0.4,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              color: AppColors.textSecondary,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.only(left: 62),
      child: Divider(height: 1),
    );
  }

  Widget _buildNotificationsTile(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFFF3B30).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              CupertinoIcons.bell_fill,
              color: Color(0xFFFF3B30),
              size: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.get('notifications'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.get('notificationsSubtitle'),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    letterSpacing: -0.1,
                  ),
                ),
              ],
            ),
          ),
          CupertinoSwitch(
            value: _notificationsEnabled,
            activeTrackColor: AppColors.primary,
            onChanged: _toggleNotifications,
          ),
        ],
      ),
    );
  }

  String _getCurrentLanguageName(BuildContext context) {
    final locale = Localizations.localeOf(context);
    switch (locale.languageCode) {
      case 'pt':
        return 'Português';
      case 'en':
        return 'English';
      case 'es':
        return 'Español';
      default:
        return 'Português';
    }
  }

  void _showLanguageSelector(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: Text(l10n.get('selectLanguage')),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _showLanguageChangeInfo(context);
            },
            child: const Text('Português (Brasil)'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _showLanguageChangeInfo(context);
            },
            child: const Text('English'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _showLanguageChangeInfo(context);
            },
            child: const Text('Español'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
      ),
    );
  }

  void _showLanguageChangeInfo(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(l10n.get('languageInfo')),
        content: Text(l10n.get('languageInfoMessage')),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Future<void> _rateApp() async {
    HapticFeedback.mediumImpact();
    final inAppReview = InAppReview.instance;
    if (await inAppReview.isAvailable()) {
      await inAppReview.requestReview();
    } else {
      // Fallback to app store
      await inAppReview.openStoreListing(appStoreId: '6758321287');
    }
  }

  void _shareApp(AppLocalizations l10n) {
    HapticFeedback.mediumImpact();
    Share.share(
      l10n.get('shareAppText'),
      subject: 'BLW Baby',
    );
  }

  Future<void> _sendFeedback() async {
    HapticFeedback.selectionClick();
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'joaofcosta1998@gmail.com',
      queryParameters: {
        'subject': 'BLW Baby - Feedback',
        'body': '\n\n---\nApp Version: $_appVersion ($_buildNumber)',
      },
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  Future<void> _openPrivacyPolicy() async {
    HapticFeedback.selectionClick();
    final Uri url = Uri.parse('https://gambitstudio.com/privacy');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openTermsOfService() async {
    HapticFeedback.selectionClick();
    final Uri url = Uri.parse('https://gambitstudio.com/terms');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
