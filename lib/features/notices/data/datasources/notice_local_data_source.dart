import 'package:notice_board/core/storage/local_storage.dart';

abstract interface class NoticeLocalDataSource {
  Map<String, bool> getSavedReadStates();

  Future<void> saveReadState(String id, bool isRead);

  Future<void> saveAllReadStates(Map<String, bool> states);

  Future<void> clearAllReadStates();
}

/// Local persistence data source for notice read/unread flags.
class NoticeLocalDataSourceImpl implements NoticeLocalDataSource {
  const NoticeLocalDataSourceImpl(this._localStorage);

  final LocalStorage _localStorage;

  @override
  Map<String, bool> getSavedReadStates() {
    return _localStorage.getReadStates();
  }

  @override
  Future<void> saveReadState(String id, bool isRead) {
    return _localStorage.saveReadState(id, isRead);
  }

  @override
  Future<void> saveAllReadStates(Map<String, bool> states) {
    return _localStorage.saveAllReadStates(states);
  }

  @override
  Future<void> clearAllReadStates() {
    return _localStorage.clearReadStates();
  }
}
