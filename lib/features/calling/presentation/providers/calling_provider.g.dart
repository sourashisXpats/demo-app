// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calling_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$launchPhoneDialerHash() => r'e93e7e32d1882336b786080a0a49f87899fa774a';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [launchPhoneDialer].
@ProviderFor(launchPhoneDialer)
const launchPhoneDialerProvider = LaunchPhoneDialerFamily();

/// See also [launchPhoneDialer].
class LaunchPhoneDialerFamily extends Family<AsyncValue<void>> {
  /// See also [launchPhoneDialer].
  const LaunchPhoneDialerFamily();

  /// See also [launchPhoneDialer].
  LaunchPhoneDialerProvider call({
    required String phoneNumber,
  }) {
    return LaunchPhoneDialerProvider(
      phoneNumber: phoneNumber,
    );
  }

  @override
  LaunchPhoneDialerProvider getProviderOverride(
    covariant LaunchPhoneDialerProvider provider,
  ) {
    return call(
      phoneNumber: provider.phoneNumber,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'launchPhoneDialerProvider';
}

/// See also [launchPhoneDialer].
class LaunchPhoneDialerProvider extends AutoDisposeFutureProvider<void> {
  /// See also [launchPhoneDialer].
  LaunchPhoneDialerProvider({
    required String phoneNumber,
  }) : this._internal(
          (ref) => launchPhoneDialer(
            ref as LaunchPhoneDialerRef,
            phoneNumber: phoneNumber,
          ),
          from: launchPhoneDialerProvider,
          name: r'launchPhoneDialerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$launchPhoneDialerHash,
          dependencies: LaunchPhoneDialerFamily._dependencies,
          allTransitiveDependencies:
              LaunchPhoneDialerFamily._allTransitiveDependencies,
          phoneNumber: phoneNumber,
        );

  LaunchPhoneDialerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.phoneNumber,
  }) : super.internal();

  final String phoneNumber;

  @override
  Override overrideWith(
    FutureOr<void> Function(LaunchPhoneDialerRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LaunchPhoneDialerProvider._internal(
        (ref) => create(ref as LaunchPhoneDialerRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        phoneNumber: phoneNumber,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _LaunchPhoneDialerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LaunchPhoneDialerProvider &&
        other.phoneNumber == phoneNumber;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, phoneNumber.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin LaunchPhoneDialerRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `phoneNumber` of this provider.
  String get phoneNumber;
}

class _LaunchPhoneDialerProviderElement
    extends AutoDisposeFutureProviderElement<void> with LaunchPhoneDialerRef {
  _LaunchPhoneDialerProviderElement(super.provider);

  @override
  String get phoneNumber => (origin as LaunchPhoneDialerProvider).phoneNumber;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
