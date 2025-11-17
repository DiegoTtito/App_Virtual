import 'package:app_vcr/features/dashboard/presentation/providers/achievement_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LogrosView extends ConsumerStatefulWidget {
  const LogrosView({Key? key}) : super(key: key);

  @override
  _AchievementsGridPageState createState() => _AchievementsGridPageState();
}

class _AchievementsGridPageState extends ConsumerState<LogrosView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(achievementProvider.notifier).getAchievements();
    });
  }

  @override
  Widget build(BuildContext context) {
    final achievements = ref.watch(achievementProvider);

    if (achievements.isLoadingAchievements) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (achievements.errorMessage.isNotEmpty) {
      return Center(
        child: Text(achievements.errorMessage),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemCount: achievements.achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements.achievements[index];
          return Card(
            color: achievement.obtained ? Colors.white : Colors.grey[300],
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 150,
                  child: Image.network(
                    achievement.icon,
                    fit: BoxFit.contain,
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (BuildContext context, Object exception,
                        StackTrace? stackTrace) {
                      return const Icon(Icons.error);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    achievement.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
