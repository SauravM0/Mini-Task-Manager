import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/task_repository.dart';
import 'services/quick_actions_service.dart';
import 'viewmodel/task_cubit.dart';
import 'ui/screens/task_list_screen.dart';
import 'ui/theme/app_theme.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final QuickActionsService quickActionsService = QuickActionsService(navigatorKey);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  quickActionsService.init();
  runApp(const MiniTaskManagerApp());
  WidgetsBinding.instance.addPostFrameCallback((_) {
    quickActionsService.processPendingAction();
  });
}

class MiniTaskManagerApp extends StatelessWidget {
  const MiniTaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => TaskRepository(),
      child: BlocProvider(
        create: (context) =>
            TaskCubit(context.read<TaskRepository>())..loadTasks(),
        child: MaterialApp(
          title: 'Mini Task Manager',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          navigatorKey: navigatorKey,
          home: const TaskListScreen(),
        ),
      ),
    );
  }
}
