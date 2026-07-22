import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../home/presentation/providers/navigation_provider.dart';

// Modern Notifier state providers for language selectors
class SourceLanguageNotifier extends Notifier<String> {
  @override
  String build() => 'English';

  void setLang(String val) => state = val;
}

final sourceLanguageProvider = NotifierProvider<SourceLanguageNotifier, String>(() {
  return SourceLanguageNotifier();
});

class TargetLanguageNotifier extends Notifier<String> {
  @override
  String build() => 'Portuguese';

  void setLang(String val) => state = val;
}

final targetLanguageProvider = NotifierProvider<TargetLanguageNotifier, String>(() {
  return TargetLanguageNotifier();
});

class TranslateScreen extends ConsumerWidget {
  const TranslateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sourceLang = ref.watch(sourceLanguageProvider);
    final targetLang = ref.watch(targetLanguageProvider);

    // Dynamic phrase mappings based on the chosen destination language
    final List<Map<String, String>> phrases = [
      {
        'english': 'I have a fever',
        'translation': targetLang == 'Portuguese'
            ? 'Eu tenho febre'
            : (targetLang == 'Spanish'
                ? 'Tengo fiebre'
                : (targetLang == 'French' ? 'J\'ai de la fièvre' : 'Ich habe Fieber')),
      },
      {
        'english': 'I need a doctor',
        'translation': targetLang == 'Portuguese'
            ? 'Eu preciso de um médico'
            : (targetLang == 'Spanish'
                ? 'Necesito un médico'
                : (targetLang == 'French' ? 'J\'ai besoin d\'un médecin' : 'Ich brauche einen Arzt')),
      },
      {
        'english': 'I\'m allergic to penicillin',
        'translation': targetLang == 'Portuguese'
            ? 'Sou alérgico a penicilina'
            : (targetLang == 'Spanish'
                ? 'Soy alérgico a la la penicilina'
                : (targetLang == 'French' ? 'Je suis allergique à la pénicilline' : 'Ich bin allergisch gegen Penicillin')),
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(
              bottom: BorderSide(color: AppColors.surfaceVariant),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // App Title & Translation Icon
                  Row(
                    children: [
                      const Icon(
                        Icons.translate,
                        color: AppColors.primary,
                        size: 24,
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        'Translate',
                        style: AppTextStyles.headlineMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Settings Action Icon Button
                  IconButton(
                    icon: const Icon(
                      Icons.settings,
                      color: AppColors.onSurfaceVariant,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Translator settings coming soon...')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0, bottom: 120.0), // space for mic FAB
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Language Selector Card
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(color: AppColors.outlineVariant.withAlpha(77)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha((0.05 * 255).round()),
                          blurRadius: 20.0,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // From Selector
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'FROM',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 6.0),
                              GestureDetector(
                                onTap: () => _showLanguagePicker(context, ref, isSource: true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(8.0),
                                    border: Border.all(color: AppColors.outlineVariant),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          sourceLang,
                                          style: AppTextStyles.bodyMd.copyWith(
                                            color: AppColors.onSurface,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_drop_down,
                                        color: AppColors.onSurfaceVariant,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Swap Button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Container(
                            margin: const EdgeInsets.only(top: 16.0),
                            child: IconButton(
                              icon: const Icon(Icons.sync_alt, color: AppColors.primary),
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.surfaceVariant,
                                padding: const EdgeInsets.all(10.0),
                              ),
                              onPressed: () {
                                ref.read(sourceLanguageProvider.notifier).setLang(targetLang);
                                ref.read(targetLanguageProvider.notifier).setLang(sourceLang);
                              },
                            ),
                          ),
                        ),

                        // To Selector
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'TO',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 6.0),
                              GestureDetector(
                                onTap: () => _showLanguagePicker(context, ref, isSource: false),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(8.0),
                                    border: Border.all(color: AppColors.outlineVariant),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          targetLang,
                                          style: AppTextStyles.bodyMd.copyWith(
                                            color: AppColors.onSurface,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_drop_down,
                                        color: AppColors.onSurfaceVariant,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32.0),

                  // 2. Quick Phrases Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      'Quick Phrases',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12.0),

                  // 3. Preconfigured Phrase Cards
                  ...phrases.map((phrase) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(color: AppColors.outlineVariant.withAlpha(77)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha((0.05 * 255).round()),
                              blurRadius: 20.0,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '"${phrase['english']}"',
                                    style: AppTextStyles.bodyLg.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.volume_up, size: 20),
                                  color: AppColors.onSurfaceVariant,
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Playing audio: "${phrase['english']}"')),
                                    );
                                  },
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Divider(color: Color(0x1A000000), height: 1.0),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '"${phrase['translation']}"',
                                    style: AppTextStyles.bodyLg.copyWith(
                                      color: AppColors.primaryContainer,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.play_arrow, size: 20),
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.primaryContainer.withAlpha(26),
                                    foregroundColor: AppColors.primaryContainer,
                                  ),
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Speaking translation: "${phrase['translation']}" in $targetLang'),
                                        backgroundColor: AppColors.primaryContainer,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 16.0),

                  // View More Phrases Text Link
                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Complete Medical Phrasebook', style: TextStyle(fontWeight: FontWeight.bold)),
                            content: SizedBox(
                              width: double.maxFinite,
                              child: ListView(
                                shrinkWrap: true,
                                children: const [
                                  ListTile(
                                    leading: Icon(Icons.local_pharmacy, color: AppColors.primary),
                                    title: Text('Pharmacy & Medication'),
                                    subtitle: Text('I need medication for fever/pain / Where is the nearest 24h pharmacy?'),
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.local_hospital, color: AppColors.error),
                                    title: Text('Emergency Admission'),
                                    subtitle: Text('Please call an ambulance / I am having severe chest pain / I need a doctor immediately.'),
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.restaurant, color: AppColors.secondary),
                                    title: Text('Allergies & Dietary'),
                                    subtitle: Text('I am severely allergic to penicillin/nuts / Does this contain dairy?'),
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.shield, color: AppColors.primaryContainer),
                                    title: Text('Insurance & Billing'),
                                    subtitle: Text('Do you accept international travel insurance? / Can I get an itemized medical receipt?'),
                                  ),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
                            ],
                          ),
                        );
                      },
                      icon: const Text('View More Phrases'),
                      label: const Icon(Icons.arrow_forward, size: 16),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        textStyle: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Floating microphone button above navbar
            Positioned(
              bottom: 16.0,
              left: 0,
              right: 0,
              child: Center(
                child: MicrophoneButton(),
              ),
            ),
          ],
        ),
      ),
      // Synchronized Bottom NavBar shell pointing to home base tab actions
      bottomNavigationBar: Container(
        height: 80.0,
        decoration: const BoxDecoration(
          color: AppColors.surfaceContainer,
          border: Border(
            top: BorderSide(color: AppColors.outlineVariant),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavTab(context, ref, HomeTab.home, Icons.home, 'Home', false),
            _buildNavTab(context, ref, HomeTab.clinics, Icons.medical_services, 'Clinics', false),
            _buildNavTab(context, ref, HomeTab.trips, Icons.flight_takeoff, 'Trips', false),
            _buildNavTab(context, ref, HomeTab.profile, Icons.person, 'Profile', true), // active tab highlight
          ],
        ),
      ),
    );
  }

  Widget _buildNavTab(
    BuildContext context,
    WidgetRef ref,
    HomeTab tab,
    IconData icon,
    String label,
    bool isActive,
  ) {
    return GestureDetector(
      onTap: () {
        ref.read(homeTabProvider.notifier).setTab(tab);
        context.go('/home');
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.onPrimary : AppColors.onSurfaceVariant,
              size: 24,
            ),
            const SizedBox(height: 2.0),
            Text(
              label,
              style: AppTextStyles.labelCaps.copyWith(
                color: isActive ? AppColors.onPrimary : AppColors.onSurfaceVariant,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, WidgetRef ref, {required bool isSource}) {
    final List<String> languages = ['English', 'Portuguese', 'Spanish', 'French', 'German'];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  isSource ? 'Select Source Language' : 'Select Target Language',
                  style: AppTextStyles.headlineMd.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(),
              ...languages.map((lang) {
                return ListTile(
                  title: Text(lang, style: const TextStyle(fontWeight: FontWeight.w600)),
                  onTap: () {
                    if (isSource) {
                      ref.read(sourceLanguageProvider.notifier).setLang(lang);
                    } else {
                      ref.read(targetLanguageProvider.notifier).setLang(lang);
                    }
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class MicrophoneButton extends StatefulWidget {
  const MicrophoneButton({super.key});

  @override
  State<MicrophoneButton> createState() => _MicrophoneButtonState();
}

class _MicrophoneButtonState extends State<MicrophoneButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) {
        setState(() {
          _isListening = true;
        });
        _animController.repeat(reverse: true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🎙️ Listening to speech voice input...'),
            duration: Duration(seconds: 4),
          ),
        );
      },
      onLongPressEnd: (_) {
        setState(() {
          _isListening = false;
        });
        _animController.stop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Processing speech translation...'),
            backgroundColor: AppColors.primaryContainer,
          ),
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Listening outer wave ring
          if (_isListening)
            ScaleTransition(
              scale: Tween<double>(begin: 1.0, end: 1.6).animate(
                CurvedAnimation(
                  parent: _animController,
                  curve: Curves.easeOut,
                ),
              ),
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withAlpha(51),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          // Core mic button
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: _isListening ? AppColors.primary : AppColors.primaryContainer,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryContainer.withAlpha(102),
                  blurRadius: 30.0,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.mic,
              color: Colors.white,
              size: 36,
            ),
          ),
        ],
      ),
    );
  }
}
