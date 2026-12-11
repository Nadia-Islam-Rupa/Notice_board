// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_dependencies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mockApiConfigHash() => r'622f3ed346aa07906f489c7e6238c801bcef4c9f';

/// Singleton configuration for the Mock API (delay + one-shot debug switches).
///
/// Copied from [mockApiConfig].
@ProviderFor(mockApiConfig)
final mockApiConfigProvider = Provider<MockApiConfig>.internal(
  mockApiConfig,
  name: r'mockApiConfigProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mockApiConfigHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MockApiConfigRef = ProviderRef<MockApiConfig>;
String _$dioClientHash() => r'd38188783b14d489dcec1829876354c02ea0e344';

/// Dio client wired with [MockNoticeInterceptor].
///
/// Copied from [dioClient].
@ProviderFor(dioClient)
final dioClientProvider = Provider<DioClient>.internal(
  dioClient,
  name: r'dioClientProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dioClientHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DioClientRef = ProviderRef<DioClient>;
String _$noticeRemoteDataSourceHash() =>
    r'6c6d4630aaaf2373e5f962ae4ec6ff4f0aca4153';

/// See also [noticeRemoteDataSource].
@ProviderFor(noticeRemoteDataSource)
final noticeRemoteDataSourceProvider =
    Provider<NoticeRemoteDataSource>.internal(
      noticeRemoteDataSource,
      name: r'noticeRemoteDataSourceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$noticeRemoteDataSourceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NoticeRemoteDataSourceRef = ProviderRef<NoticeRemoteDataSource>;
String _$noticeLocalDataSourceHash() =>
    r'b36650656f245a0d5d2904680eb642892a66dd32';

/// See also [noticeLocalDataSource].
@ProviderFor(noticeLocalDataSource)
final noticeLocalDataSourceProvider = Provider<NoticeLocalDataSource>.internal(
  noticeLocalDataSource,
  name: r'noticeLocalDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$noticeLocalDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NoticeLocalDataSourceRef = ProviderRef<NoticeLocalDataSource>;
String _$noticeRepositoryHash() => r'407a2bffc854ec28ab3db1bb36b43ba2cbfe6a3a';

/// See also [noticeRepository].
@ProviderFor(noticeRepository)
final noticeRepositoryProvider = Provider<NoticeRepository>.internal(
  noticeRepository,
  name: r'noticeRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$noticeRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NoticeRepositoryRef = ProviderRef<NoticeRepository>;
String _$getNoticesUseCaseHash() => r'8ca41dca09bf8a54cb0ac20d96f4685530197fad';

/// See also [getNoticesUseCase].
@ProviderFor(getNoticesUseCase)
final getNoticesUseCaseProvider = Provider<GetNotices>.internal(
  getNoticesUseCase,
  name: r'getNoticesUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getNoticesUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetNoticesUseCaseRef = ProviderRef<GetNotices>;
String _$markNoticeReadUseCaseHash() =>
    r'5697e5cd2ba1a5c95f8ffe9d90856cfbd21c8689';

/// See also [markNoticeReadUseCase].
@ProviderFor(markNoticeReadUseCase)
final markNoticeReadUseCaseProvider = Provider<MarkNoticeRead>.internal(
  markNoticeReadUseCase,
  name: r'markNoticeReadUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$markNoticeReadUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MarkNoticeReadUseCaseRef = ProviderRef<MarkNoticeRead>;
String _$markAllReadUseCaseHash() =>
    r'80d87b1880c82b9ce19f205b7d38589708d9c011';

/// See also [markAllReadUseCase].
@ProviderFor(markAllReadUseCase)
final markAllReadUseCaseProvider = Provider<MarkAllRead>.internal(
  markAllReadUseCase,
  name: r'markAllReadUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$markAllReadUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MarkAllReadUseCaseRef = ProviderRef<MarkAllRead>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
