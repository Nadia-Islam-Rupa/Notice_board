import 'package:notice_board/core/constants/app_constants.dart';

/// Controls artificial latency and one-shot debug failure switches for the Mock API.
class MockApiConfig {
  MockApiConfig({
    this.responseDelay = AppConstants.verificationApiDelay,
    this.failNextLoad = false,
    this.failNextSave = false,
    this.returnEmptyNextLoad = false,
  });

  /// Artificial latency applied to every mock API call.
  /// Defaults to 5 seconds for loading-state verification per assessment brief.
  Duration responseDelay;

  /// One-shot switch: when true, the next GET /notices call fails once.
  bool failNextLoad;

  /// One-shot switch: when true, the next POST read/unread/read-all call fails once.
  bool failNextSave;

  /// One-shot switch: when true, the next GET /notices call returns an empty list once.
  bool returnEmptyNextLoad;

  bool consumeFailNextLoad() {
    if (!failNextLoad) return false;
    failNextLoad = false;
    return true;
  }

  bool consumeFailNextSave() {
    if (!failNextSave) return false;
    failNextSave = false;
    return true;
  }

  bool consumeReturnEmptyNextLoad() {
    if (!returnEmptyNextLoad) return false;
    returnEmptyNextLoad = false;
    return true;
  }
}
