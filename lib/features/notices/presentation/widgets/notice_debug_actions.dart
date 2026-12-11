import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/app/providers/app_providers.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/storage/local_storage_provider.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_provider.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_header.dart';

/// Executes Mock API debug actions triggered from [NoticeHeader].
Future<void> handleNoticeDebugAction(
  BuildContext context,
  WidgetRef ref,
  MockDebugAction action,
) async {
  final config = ref.read(mockApiConfigProvider);
  switch (action) {
    case MockDebugAction.toggleDelay:
      config.responseDelay =
          config.responseDelay == AppConstants.verificationApiDelay
          ? AppConstants.demoApiDelay
          : AppConstants.verificationApiDelay;
      (context as Element).markNeedsBuild();
    case MockDebugAction.failNextLoad:
      config.failNextLoad = true;
      _showInfo(context, 'debug_scheduled_message'.tr());
    case MockDebugAction.failNextSave:
      config.failNextSave = true;
      _showInfo(context, 'debug_scheduled_message'.tr());
    case MockDebugAction.emptyNextLoad:
      config.returnEmptyNextLoad = true;
      _showInfo(context, 'debug_scheduled_message'.tr());
    case MockDebugAction.resetReadStates:
      await ref.read(localStorageProvider).clearReadStates();
      ref.read(dioClientProvider).resetMockState();
      if (context.mounted) _showInfo(context, 'debug_reset_done'.tr());
      await ref.read(noticeControllerProvider.notifier).loadNotices();
  }
}

void _showInfo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(duration: const Duration(seconds: 2), content: Text(message)),
    );
}
