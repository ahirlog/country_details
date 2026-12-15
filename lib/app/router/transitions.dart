import 'package:animations/animations.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

bool get _isCupertino =>
    defaultTargetPlatform == TargetPlatform.iOS ||
    defaultTargetPlatform == TargetPlatform.macOS;

/// Push transition: Material shared-axis on Android/desktop, native
/// swipe-back page on Apple platforms.
Page<void> pushPage(
  GoRouterState state,
  Widget child, {
  SharedAxisTransitionType type = SharedAxisTransitionType.horizontal,
}) {
  if (_isCupertino && type == SharedAxisTransitionType.horizontal) {
    return CupertinoPage<void>(key: state.pageKey, child: child);
  }
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: Motion.long,
    transitionsBuilder: (context, animation, secondary, child) {
      if (context.reduceMotion) return child;
      return SharedAxisTransition(
        animation: animation,
        secondaryAnimation: secondary,
        transitionType: type,
        fillColor: Theme.of(context).colorScheme.surface,
        child: child,
      );
    },
  );
}

/// Fade + gentle zoom, used when the splash hands over to the app.
Page<void> fadeScalePage(GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: Motion.extraLong,
      transitionsBuilder: (context, animation, _, child) {
        if (context.reduceMotion) return child;
        final curved = CurvedAnimation(
          parent: animation,
          curve: Motion.emphasized,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1).animate(curved),
            child: child,
          ),
        );
      },
    );

/// Keeps every tab's navigator alive (like an IndexedStack) and animates
/// tab switches with a Material fade-through.
class FadeThroughBranchContainer extends StatefulWidget {
  const FadeThroughBranchContainer({
    required this.currentIndex,
    required this.children,
    super.key,
  });

  final int currentIndex;
  final List<Widget> children;

  @override
  State<FadeThroughBranchContainer> createState() =>
      _FadeThroughBranchContainerState();
}

class _FadeThroughBranchContainerState extends State<FadeThroughBranchContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.medium,
    value: 1,
  );
  int? _previousIndex;

  @override
  void didUpdateWidget(FadeThroughBranchContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _previousIndex = oldWidget.currentIndex;
      _controller
        ..duration = context.motion(Motion.medium)
        ..forward(from: 0).whenComplete(() {
          if (mounted) setState(() => _previousIndex = null);
        });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < widget.children.length; i++)
          _slot(i, widget.children[i]),
      ],
    );
  }

  // The widget structure per slot never changes, so navigator state is kept.
  Widget _slot(int index, Widget child) {
    final isCurrent = index == widget.currentIndex;
    final isOutgoing = index == _previousIndex;
    return KeyedSubtree(
      key: ValueKey(index),
      child: Offstage(
        offstage: !isCurrent && !isOutgoing,
        child: TickerMode(
          enabled: isCurrent,
          child: IgnorePointer(
            ignoring: !isCurrent,
            child: FadeThroughTransition(
              animation: isCurrent ? _controller : kAlwaysCompleteAnimation,
              secondaryAnimation: isOutgoing
                  ? _controller
                  : kAlwaysDismissedAnimation,
              fillColor: Colors.transparent,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
