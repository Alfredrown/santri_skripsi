import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import '../accessibility/a11y_constants.dart';
import '../theme/app_colors.dart';

/// Accessible empty-state fallback shown when a search query returns no matches.
class EmptySearchState extends StatelessWidget {
  const EmptySearchState({
    super.key,
    required this.query,
    required this.onReset,
    this.suggestion = 'Coba gunakan kata kunci lain yang lebih umum.',
  });

  final String query;
  final VoidCallback onReset;
  final String suggestion;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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
              size: 28,
              color: AppColors.primaryNavy,
            ),
          ),
          const Gap(12),
          MergeSemantics(
            child: Column(
              children: [
                Text(
                  'Tidak ditemukan hasil untuk "$query"',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                ),
                const Gap(6),
                Text(
                  suggestion,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const Gap(16),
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
                backgroundColor: AppColors.primaryContainer,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
