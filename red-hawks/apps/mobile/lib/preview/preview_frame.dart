import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/routing/app_router.dart';
import 'preview_fixtures.dart';

/// Labels every preview frame as simulated and links back to the index.
class PreviewFrame extends ConsumerWidget {
  const PreviewFrame({required this.auth, required this.child, super.key});

  static const bannerKey = Key('preview.banner');
  static const menuKey = Key('preview.menu');

  final PreviewAuthenticationRepository auth;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final media = MediaQuery.of(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: const Color(0xFF1F1F1F),
        child: Column(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(top: media.padding.top),
              child: SizedBox(
                key: bannerKey,
                height: 28,
                child: Row(
                  children: <Widget>[
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'PREVIEW · simulated data · no live sign-in or API',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                    Semantics(
                      button: true,
                      label: 'Open preview menu',
                      child: GestureDetector(
                        key: menuKey,
                        behavior: HitTestBehavior.opaque,
                        onTap: () => ref.read(appRouterProvider).go(
                          previewIndexPath,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Center(
                            child: Text(
                              'MENU',
                              style: TextStyle(
                                color: Color(0xFFFFB4B4),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
