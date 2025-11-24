import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quick_actions/quick_actions.dart';

import '../ui/screens/add_task_screen.dart';

class QuickActionsService {
  QuickActionsService(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;
  final QuickActions _quickActions = const QuickActions();
  String? _pendingAction; // Cache action if navigator is not ready yet.

  bool get _isQuickActionsSupported => !kIsWeb && Platform.isIOS;

  void init() {
    if (!_isQuickActionsSupported) return;

    _quickActions.initialize(_handleQuickAction);
    _quickActions.setShortcutItems(const <ShortcutItem>[
      ShortcutItem(
        type: 'add_task',
        localizedTitle: 'Add New Task',
        icon: 'add',
      ),
      ShortcutItem(
        type: 'view_tasks',
        localizedTitle: 'View Tasks',
        icon: 'list',
      ),
    ]);
  }

  void processPendingAction() {
    final pending = _pendingAction;
    if (pending == null) return;
    _pendingAction = null;
    _handleQuickAction(pending);
  }

  void _handleQuickAction(String type) {
    if (!_isQuickActionsSupported) return;

    final navigator = navigatorKey.currentState;
    if (navigator == null || !navigator.mounted) {
      _pendingAction = type;
      return;
    }

    _pendingAction = null;

    switch (type) {
      case 'add_task':
        _popToRoot(navigator);
        navigator.push(
          MaterialPageRoute(
            builder: (_) => const AddTaskScreen(),
          ),
        );
        break;
      case 'view_tasks':
        _popToRoot(navigator);
        break;
      default:
        break;
    }
  }

  void _popToRoot(NavigatorState navigator) {
    navigator.popUntil((route) => route.isFirst);
  }
}
