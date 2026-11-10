// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Watch all properties (auto-updates when data changes).

@ProviderFor(propertiesStream)
final propertiesStreamProvider = PropertiesStreamFamily._();

/// Watch all properties (auto-updates when data changes).

final class PropertiesStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Property>>,
          List<Property>,
          Stream<List<Property>>
        >
    with $FutureModifier<List<Property>>, $StreamProvider<List<Property>> {
  /// Watch all properties (auto-updates when data changes).
  PropertiesStreamProvider._({
    required PropertiesStreamFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'propertiesStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertiesStreamHash();

  @override
  String toString() {
    return r'propertiesStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Property>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Property>> create(Ref ref) {
    final argument = this.argument as bool;
    return propertiesStream(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PropertiesStreamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertiesStreamHash() => r'bd4dd734751ee8c2435f1c949485ae83ad0a4c9e';

/// Watch all properties (auto-updates when data changes).

final class PropertiesStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Property>>, bool> {
  PropertiesStreamFamily._()
    : super(
        retry: null,
        name: r'propertiesStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watch all properties (auto-updates when data changes).

  PropertiesStreamProvider call({bool includeArchived = false}) =>
      PropertiesStreamProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'propertiesStreamProvider';
}

/// Get all properties (future).

@ProviderFor(properties)
final propertiesProvider = PropertiesFamily._();

/// Get all properties (future).

final class PropertiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Property>>,
          List<Property>,
          FutureOr<List<Property>>
        >
    with $FutureModifier<List<Property>>, $FutureProvider<List<Property>> {
  /// Get all properties (future).
  PropertiesProvider._({
    required PropertiesFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'propertiesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertiesHash();

  @override
  String toString() {
    return r'propertiesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Property>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Property>> create(Ref ref) {
    final argument = this.argument as bool;
    return properties(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PropertiesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertiesHash() => r'2414d0af4a83bf21d2ec6fbbb62540a089d03bc1';

/// Get all properties (future).

final class PropertiesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Property>>, bool> {
  PropertiesFamily._()
    : super(
        retry: null,
        name: r'propertiesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get all properties (future).

  PropertiesProvider call({bool includeArchived = false}) =>
      PropertiesProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'propertiesProvider';
}

/// Get a single property by ID.
/// This provider auto-refreshes when propertiesStream emits new data.

@ProviderFor(property)
final propertyProvider = PropertyFamily._();

/// Get a single property by ID.
/// This provider auto-refreshes when propertiesStream emits new data.

final class PropertyProvider
    extends
        $FunctionalProvider<
          AsyncValue<Property?>,
          Property?,
          FutureOr<Property?>
        >
    with $FutureModifier<Property?>, $FutureProvider<Property?> {
  /// Get a single property by ID.
  /// This provider auto-refreshes when propertiesStream emits new data.
  PropertyProvider._({
    required PropertyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'propertyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertyHash();

  @override
  String toString() {
    return r'propertyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Property?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Property?> create(Ref ref) {
    final argument = this.argument as int;
    return property(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PropertyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertyHash() => r'2d59509db54fa0c6ee6784951dfb958fda8533ef';

/// Get a single property by ID.
/// This provider auto-refreshes when propertiesStream emits new data.

final class PropertyFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Property?>, int> {
  PropertyFamily._()
    : super(
        retry: null,
        name: r'propertyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get a single property by ID.
  /// This provider auto-refreshes when propertiesStream emits new data.

  PropertyProvider call(int id) => PropertyProvider._(argument: id, from: this);

  @override
  String toString() => r'propertyProvider';
}

/// Watch rooms for a property (auto-updates when data changes).

@ProviderFor(roomsForPropertyStream)
final roomsForPropertyStreamProvider = RoomsForPropertyStreamFamily._();

/// Watch rooms for a property (auto-updates when data changes).

final class RoomsForPropertyStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Room>>,
          List<Room>,
          Stream<List<Room>>
        >
    with $FutureModifier<List<Room>>, $StreamProvider<List<Room>> {
  /// Watch rooms for a property (auto-updates when data changes).
  RoomsForPropertyStreamProvider._({
    required RoomsForPropertyStreamFamily super.from,
    required (int, {bool includeArchived}) super.argument,
  }) : super(
         retry: null,
         name: r'roomsForPropertyStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$roomsForPropertyStreamHash();

  @override
  String toString() {
    return r'roomsForPropertyStreamProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<Room>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Room>> create(Ref ref) {
    final argument = this.argument as (int, {bool includeArchived});
    return roomsForPropertyStream(
      ref,
      argument.$1,
      includeArchived: argument.includeArchived,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RoomsForPropertyStreamProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$roomsForPropertyStreamHash() =>
    r'def0e58df56c2c3faf6d5a2acb5822f676150c55';

/// Watch rooms for a property (auto-updates when data changes).

final class RoomsForPropertyStreamFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<Room>>,
          (int, {bool includeArchived})
        > {
  RoomsForPropertyStreamFamily._()
    : super(
        retry: null,
        name: r'roomsForPropertyStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watch rooms for a property (auto-updates when data changes).

  RoomsForPropertyStreamProvider call(
    int propertyId, {
    bool includeArchived = false,
  }) => RoomsForPropertyStreamProvider._(
    argument: (propertyId, includeArchived: includeArchived),
    from: this,
  );

  @override
  String toString() => r'roomsForPropertyStreamProvider';
}

/// Get rooms for a property.

@ProviderFor(roomsForProperty)
final roomsForPropertyProvider = RoomsForPropertyFamily._();

/// Get rooms for a property.

final class RoomsForPropertyProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Room>>,
          List<Room>,
          FutureOr<List<Room>>
        >
    with $FutureModifier<List<Room>>, $FutureProvider<List<Room>> {
  /// Get rooms for a property.
  RoomsForPropertyProvider._({
    required RoomsForPropertyFamily super.from,
    required (int, {bool includeArchived}) super.argument,
  }) : super(
         retry: null,
         name: r'roomsForPropertyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$roomsForPropertyHash();

  @override
  String toString() {
    return r'roomsForPropertyProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<Room>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Room>> create(Ref ref) {
    final argument = this.argument as (int, {bool includeArchived});
    return roomsForProperty(
      ref,
      argument.$1,
      includeArchived: argument.includeArchived,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RoomsForPropertyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$roomsForPropertyHash() => r'f4a7fffcedd48827589981709b5b7a34cd3e87d1';

/// Get rooms for a property.

final class RoomsForPropertyFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<Room>>,
          (int, {bool includeArchived})
        > {
  RoomsForPropertyFamily._()
    : super(
        retry: null,
        name: r'roomsForPropertyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get rooms for a property.

  RoomsForPropertyProvider call(
    int propertyId, {
    bool includeArchived = false,
  }) => RoomsForPropertyProvider._(
    argument: (propertyId, includeArchived: includeArchived),
    from: this,
  );

  @override
  String toString() => r'roomsForPropertyProvider';
}

/// Get a single room by ID.
/// This provider auto-refreshes when room data changes.

@ProviderFor(room)
final roomProvider = RoomFamily._();

/// Get a single room by ID.
/// This provider auto-refreshes when room data changes.

final class RoomProvider
    extends $FunctionalProvider<AsyncValue<Room?>, Room?, FutureOr<Room?>>
    with $FutureModifier<Room?>, $FutureProvider<Room?> {
  /// Get a single room by ID.
  /// This provider auto-refreshes when room data changes.
  RoomProvider._({required RoomFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'roomProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roomHash();

  @override
  String toString() {
    return r'roomProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Room?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Room?> create(Ref ref) {
    final argument = this.argument as int;
    return room(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RoomProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$roomHash() => r'e5fe5aad57f9a60fa784920f1067b6e9ef40f6bd';

/// Get a single room by ID.
/// This provider auto-refreshes when room data changes.

final class RoomFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Room?>, int> {
  RoomFamily._()
    : super(
        retry: null,
        name: r'roomProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get a single room by ID.
  /// This provider auto-refreshes when room data changes.

  RoomProvider call(int id) => RoomProvider._(argument: id, from: this);

  @override
  String toString() => r'roomProvider';
}

/// Get all rooms.

@ProviderFor(allRooms)
final allRoomsProvider = AllRoomsFamily._();

/// Get all rooms.

final class AllRoomsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Room>>,
          List<Room>,
          FutureOr<List<Room>>
        >
    with $FutureModifier<List<Room>>, $FutureProvider<List<Room>> {
  /// Get all rooms.
  AllRoomsProvider._({
    required AllRoomsFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'allRoomsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$allRoomsHash();

  @override
  String toString() {
    return r'allRoomsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Room>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Room>> create(Ref ref) {
    final argument = this.argument as bool;
    return allRooms(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AllRoomsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$allRoomsHash() => r'4dfa7e1f0ec6d866841099a33a8d01a774f5f09d';

/// Get all rooms.

final class AllRoomsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Room>>, bool> {
  AllRoomsFamily._()
    : super(
        retry: null,
        name: r'allRoomsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get all rooms.

  AllRoomsProvider call({bool includeArchived = false}) =>
      AllRoomsProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'allRoomsProvider';
}

/// Watch all rooms (auto-updates when data changes).

@ProviderFor(allRoomsStream)
final allRoomsStreamProvider = AllRoomsStreamFamily._();

/// Watch all rooms (auto-updates when data changes).

final class AllRoomsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Room>>,
          List<Room>,
          Stream<List<Room>>
        >
    with $FutureModifier<List<Room>>, $StreamProvider<List<Room>> {
  /// Watch all rooms (auto-updates when data changes).
  AllRoomsStreamProvider._({
    required AllRoomsStreamFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'allRoomsStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$allRoomsStreamHash();

  @override
  String toString() {
    return r'allRoomsStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Room>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Room>> create(Ref ref) {
    final argument = this.argument as bool;
    return allRoomsStream(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AllRoomsStreamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$allRoomsStreamHash() => r'caf5a6ae8db6667820868a243e87ab98b393ac5c';

/// Watch all rooms (auto-updates when data changes).

final class AllRoomsStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Room>>, bool> {
  AllRoomsStreamFamily._()
    : super(
        retry: null,
        name: r'allRoomsStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watch all rooms (auto-updates when data changes).

  AllRoomsStreamProvider call({bool includeArchived = false}) =>
      AllRoomsStreamProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'allRoomsStreamProvider';
}
