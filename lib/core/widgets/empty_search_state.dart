import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import '../accessibility/a11y_constants.dart';
import '../theme/app_colors.dart';

/// Accessible empty-state fallback shown when search/filter yields no results.
class EmptySearchState extends StatelessWidget {
  const EmptySearchState({
    super.key,
    required this.query,
    required this.entityLabel,
    required this.onReset,
  });

  final String query;
  final String entityLabel;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final trimmed = query.trim();
    final title = trimmed.isNotEmpty
        ? '$entityLabel "$trimmed" tidak ditemukan'
        : 'Tidak ada $entityLabel yang sesuai';

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.outline),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: AppColors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 26,
                color: AppColors.primaryNavy,
              ),
            ),
            const Gap(12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.onSurface,
              ),
            ),
            const Gap(6),
            const Text(
              'Periksa ejaan kata kunci Anda atau reset pencarian untuk melihat seluruh daftar.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const Gap(14),
            ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: A11yConstants.minTouchTargetSize,
              ),
              child: OutlinedButton.icon(
                onPressed: onReset,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 18,
                  color: AppColors.primaryNavy,
                ),
                label: const Text(
                  'Reset Pencarian',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryNavy,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.outline),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
