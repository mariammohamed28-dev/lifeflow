// ignore_for_file: use_build_context_synchronously

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/notifications/logic/notifications_cubit.dart';
import 'package:lifeflow/features/notifications/logic/notifications_state.dart';
import 'package:lifeflow/features/notifications/presentation/widgets/notifications_empty_state.dart';
import 'package:lifeflow/features/notifications/presentation/widgets/notifications_list.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _isOpeningRequest = false;

  Future<void> _openBloodRequest(String requestId) async {
    if (!mounted || _isOpeningRequest) {
      return;
    }

    if (requestId.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Blood request is unavailable.')),
      );
      return;
    }

    _isOpeningRequest = true;
    try {
      await context.push('/bloodRequestDetailsScreen', extra: requestId.trim());
    } catch (error, stackTrace) {
      debugPrint('Open Blood Request Error: $error');

      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open blood request.')),
      );
    } finally {
      _isOpeningRequest = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: context.backgroundColor,

      appBar: AppBar(
        backgroundColor: context.backgroundColor,
        foregroundColor: colors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,

        title: Text(
          'Notifications',
          style: TextStyles.font18BlackBold.copyWith(color: colors.onSurface),
        ),
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          if (state is NotificationsInitial || state is NotificationsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NotificationsFailure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.errorMessage,
                      textAlign: TextAlign.center,
                      style: TextStyles.font12GreyRegular.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    verticalSpace(12.h),
                    FilledButton(
                      onPressed: () {
                        context.read<NotificationsCubit>().retry();
                      },
                      child: Text(
                        'Try again',
                        style: TextStyles.font12GreyRegular.copyWith(
                          color: colors.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is NotificationsSuccess) {
            if (state.notifications.isEmpty) {
              return const NotificationsEmptyState();
            }

            return NotificationsList(
              notifications: state.notifications,
              onNotificationTap: (notification) {
                _openBloodRequest(notification.requestId);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
