import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

/// Wraps a screen with Flutter's OS-level `Title` widget plus `scopesRoute: true`
/// and `namesRoute: true` so Android TalkBack, SwipeWalk, and iOS VoiceOver
/// announce the proper screen title instead of "Untitled screen".
class AccessibleRoute extends StatelessWidget {
  const AccessibleRoute({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Title(
      title: title,
      color: AppColors.primary,
      child: Semantics(
        scopesRoute: true,
        namesRoute: true,
        explicitChildNodes: true,
        label: title,
        child: child,
      ),
    );
  }
}
