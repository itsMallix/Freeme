import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/auth/presentation/providers/auth_provider.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:provider/provider.dart';

class DiagnoseDetailPage extends StatelessWidget {
  const DiagnoseDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final diagnose = context.watch<DiagnoseProvider>();
    final canProceed = diagnose.isReasonsValid;

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.neutralWhite,
          ),
        ),
        backgroundColor: AppColors.primaryDarkPurple,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Text(
              "Berikan Alasan Kuat",
              style: AppTypography.heading2.copyWith(
                color: AppColors.neutralWhite,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Tentukan Alasan Stop PMO",
              style: AppTypography.heading2.copyWith(
                color: AppColors.neutralWhite,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Pilih minimal 1 alasan (bisa lebih dari satu)",
              style: AppTypography.caption.copyWith(
                color: AppColors.neutralMetallicSilver,
              ),
            ),
            const SizedBox(height: 28),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.4,
                ),
                itemCount: DiagnoseProvider.strongReasons.length,
                itemBuilder: (context, index) {
                  final reason = DiagnoseProvider.strongReasons[index];
                  final isSelected = diagnose.selectedReasons.contains(reason);

                  return InkWell(
                    onTap: () =>
                        context.read<DiagnoseProvider>().toggleReason(reason),
                    borderRadius: BorderRadius.circular(10),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryPastelOrange.withOpacity(0.18)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryPastelOrange
                              : AppColors.primaryElectricIndigo,
                          width: isSelected ? 1.8 : 1.0,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isSelected) ...[
                            const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.primaryPastelOrange,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                          ],
                          Flexible(
                            child: Text(
                              reason,
                              style: AppTypography.subtitle3.copyWith(
                                color: isSelected
                                    ? AppColors.primaryPastelOrange
                                    : AppColors.neutralWhite,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: canProceed
            ? AppColors.primaryPastelOrange
            : AppColors.neutralMetallicSilver.withOpacity(0.4),
        onPressed: canProceed
            ? () async {
                final diagnoseProvider = context.read<DiagnoseProvider>();
                final statsProvider = context.read<UserStatsProvider>();
                final authProvider = context.read<AuthProvider>();

                diagnoseProvider.completeOnboarding();
                statsProvider.initializeFromDiagnose(
                  displayName: diagnoseProvider.displayName,
                  characterAsset: diagnoseProvider.characterAssetPath,
                );

                await authProvider.syncDiagnose(
                  displayName: diagnoseProvider.displayName,
                  gender: diagnoseProvider.gender == CharacterGender.female
                      ? 'female'
                      : 'male',
                  characterId: diagnoseProvider.selectedCharacterId,
                  selectedReasons: diagnoseProvider.selectedReasons.toList(),
                );

                if (!context.mounted) return;
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.main,
                  (route) => false,
                );
              }
            : null,
        child: Icon(
          Icons.navigate_next_rounded,
          color: canProceed
              ? AppColors.primaryDarkPurple
              : AppColors.neutralWhite.withOpacity(0.6),
        ),
      ),
    );
  }
}
