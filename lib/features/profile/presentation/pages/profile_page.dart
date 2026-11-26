import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/auth/presentation/providers/auth_provider.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:freeme/features/home/presentation/providers/streak_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:freeme/features/home/presentation/widgets/milestone_streak_list.dart';
import 'package:freeme/features/profile/data/models/objective_card_model.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showEditNameDialog(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.secondaryGrapePurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Edit Display Name',
          style: AppTypography.heading2.copyWith(color: AppColors.neutralWhite),
        ),
        content: TextField(
          controller: controller,
          maxLength: 20,
          style:
              AppTypography.bodyText1.copyWith(color: AppColors.neutralWhite),
          cursorColor: AppColors.primaryPastelOrange,
          decoration: InputDecoration(
            hintText: 'Display Name (3-20 karakter)',
            hintStyle: AppTypography.bodyText2
                .copyWith(color: AppColors.neutralMetallicSilver),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Batal',
              style: AppTypography.subtitle3
                  .copyWith(color: AppColors.neutralMetallicSilver),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPastelOrange,
            ),
            onPressed: () async {
              final next = controller.text.trim();
              if (next.length < 3 || next.length > 20) return;
              context.read<UserStatsProvider>().updateDisplayName(next);
              await context.read<AuthProvider>().updateProfileName(next);
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: Text(
              'Simpan',
              style: AppTypography.subtitle3
                  .copyWith(color: AppColors.primaryDarkPurple),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.secondaryGrapePurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Hapus Akun & Semua Data?',
          style: AppTypography.heading2.copyWith(
            color: AppColors.negativeFieryRose,
          ),
        ),
        content: Text(
          'Tindakan ini bersifat permanen. Seluruh profil, riwayat streak, habits, dan rutinitas kamu akan dihapus.',
          style: AppTypography.bodyText2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Batal',
              style: AppTypography.subtitle3
                  .copyWith(color: AppColors.neutralMetallicSilver),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.negativeFieryRose,
            ),
            onPressed: () async {
              final auth = context.read<AuthProvider>();
              final diagnose = context.read<DiagnoseProvider>();
              Navigator.pop(dialogContext);
              await auth.deleteAccount();
              diagnose.reset();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRouter.auth,
                (route) => false,
              );
            },
            child: Text(
              'Hapus Permanen',
              style: AppTypography.subtitle3
                  .copyWith(color: AppColors.neutralWhite),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStatsProvider>();
    final streak = context.watch<StreakProvider>();

    final List<ObjectiveCard> objectiveData = [
      ObjectiveCard(
        title: "Set Goals",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Habits Baik",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Rutinitas Terstruktur",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Gabung Clan",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Minta Pertolongan",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Bagikan Perjalanan",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
    ];

    final usernameSlug = stats.displayName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9_]'), '');

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.secondaryGrapePurple,
                    radius: 40,
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: SvgPicture.asset(
                        stats.characterAsset,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                stats.displayName,
                                style: AppTypography.subtitle1
                                    .copyWith(color: AppColors.neutralWhite),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => _showEditNameDialog(
                                context,
                                stats.displayName,
                              ),
                              icon: const Icon(
                                Icons.edit_rounded,
                                size: 18,
                                color: AppColors.primaryPastelOrange,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '@${usernameSlug.isEmpty ? 'pejuang' : usernameSlug} • Level ${stats.level}',
                          style: AppTypography.subtitle3.copyWith(
                            color: AppColors.neutralMetallicSilver,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.primaryElectricIndigo
                                .withOpacity(0.5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CircleAvatar(
                                backgroundColor: AppColors.primaryPastelOrange,
                                radius: 7,
                                child: Icon(
                                  Icons.circle,
                                  color: AppColors.neutralWhite,
                                  size: 5,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Bagikan kemenangan!",
                                style: AppTypography.caption
                                    .copyWith(color: AppColors.neutralWhite),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _ProfileStatCard(
                      dotColor: AppColors.primaryPastelOrange,
                      value: streak.formattedLongestStreak,
                      label: "Streak Terbanyak",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ProfileStatCard(
                      dotColor: AppColors.negativeFieryRose,
                      value: "${streak.totalRelapses} Kali",
                      label: "Total Relapse",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _ProfileStatCard(
                      dotColor: AppColors.secondaryUfoGreen,
                      value: "${stats.totalPositiveHabits}",
                      label: "Habits Positif",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ProfileStatCard(
                      dotColor: AppColors.secondaryCyanCornflower,
                      value: "${stats.totalRoutinesCompleted}",
                      label: "Rutinitas Selesai",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "Pencapaian Milestone Streak",
                style: AppTypography.subtitle1.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 10),
              const SizedBox(
                height: 150,
                width: double.infinity,
                child: BuildMilestone(),
              ),
              Text(
                "Pencapaian Misi Objektif",
                style: AppTypography.subtitle2.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(
                  height: 530,
                  width: double.infinity,
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                    ),
                    itemCount: objectiveData.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: ((context, index) {
                      final data = objectiveData[index];
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.primaryElectricIndigo,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 70,
                              width: 70,
                              child: SvgPicture.asset(data.image),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              data.title,
                              style: AppTypography.bodyText2.copyWith(
                                color: AppColors.neutralWhite,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Pengaturan Akun",
                style: AppTypography.subtitle2.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primaryElectricIndigo.withOpacity(0.6),
                  ),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.logout_rounded,
                        color: AppColors.primaryPastelOrange,
                      ),
                      title: Text(
                        "Keluar (Logout)",
                        style: AppTypography.bodyText2.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                      onTap: () async {
                        await context.read<AuthProvider>().logout();
                        if (!context.mounted) return;
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRouter.auth,
                          (route) => false,
                        );
                      },
                    ),
                    Divider(
                      height: 1,
                      color: AppColors.primaryElectricIndigo.withOpacity(0.4),
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.delete_forever_rounded,
                        color: AppColors.negativeFieryRose,
                      ),
                      title: Text(
                        "Hapus Akun & Semua Data",
                        style: AppTypography.bodyText2.copyWith(
                          color: AppColors.negativeFieryRose,
                        ),
                      ),
                      onTap: () => _showDeleteAccountDialog(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Divider(color: AppColors.neutralMetallicSilver),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  "Copyright @freeme 2026",
                  style: AppTypography.caption.copyWith(
                    color: AppColors.neutralMetallicSilver,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  final Color dotColor;
  final String value;
  final String label;

  const _ProfileStatCard({
    required this.dotColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: AppColors.primaryElectricIndigo,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.circle,
                color: dotColor,
                size: 12,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  value,
                  style: AppTypography.bodyText2.copyWith(
                    color: AppColors.neutralWhite,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.caption.copyWith(
              color: AppColors.neutralMetallicSilver,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
