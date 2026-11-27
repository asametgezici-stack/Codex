// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userStream)
final userStreamProvider = UserStreamFamily._();

final class UserStreamProvider extends $FunctionalProvider<
        AsyncValue<DocumentSnapshot<Object?>>,
        DocumentSnapshot<Object?>,
        Stream<DocumentSnapshot<Object?>>>
    with
        $FutureModifier<DocumentSnapshot<Object?>>,
        $StreamProvider<DocumentSnapshot<Object?>> {
  UserStreamProvider._(
      {required UserStreamFamily super.from, required String super.argument})
      : super(
          retry: null,
          name: r'userStreamProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$userStreamHash();

  @override
  String toString() {
    return r'userStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<DocumentSnapshot<Object?>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<DocumentSnapshot<Object?>> create(Ref ref) {
    final argument = this.argument as String;
    return userStream(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UserStreamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userStreamHash() => r'322d7e1206f796b74ce04742ca73ac0012001b99';

final class UserStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<DocumentSnapshot<Object?>>, String> {
  UserStreamFamily._()
      : super(
          retry: null,
          name: r'userStreamProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  UserStreamProvider call(
    String userId,
  ) =>
      UserStreamProvider._(argument: userId, from: this);

  @override
  String toString() => r'userStreamProvider';
}

@ProviderFor(chatUnreadCount)
final chatUnreadCountProvider = ChatUnreadCountFamily._();

final class ChatUnreadCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  ChatUnreadCountProvider._(
      {required ChatUnreadCountFamily super.from,
      required ({
        String chatId,
        String userId,
      })
          super.argument})
      : super(
          retry: null,
          name: r'chatUnreadCountProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$chatUnreadCountHash();

  @override
  String toString() {
    return r'chatUnreadCountProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    final argument = this.argument as ({
      String chatId,
      String userId,
    });
    return chatUnreadCount(
      ref,
      chatId: argument.chatId,
      userId: argument.userId,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChatUnreadCountProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatUnreadCountHash() => r'7e0832cc547030e89f04a9ddcbd32dac10ee826b';

final class ChatUnreadCountFamily extends $Family
    with
        $FunctionalFamilyOverride<
            Stream<int>,
            ({
              String chatId,
              String userId,
            })> {
  ChatUnreadCountFamily._()
      : super(
          retry: null,
          name: r'chatUnreadCountProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  ChatUnreadCountProvider call({
    required String chatId,
    required String userId,
  }) =>
      ChatUnreadCountProvider._(argument: (
        chatId: chatId,
        userId: userId,
      ), from: this);

  @override
  String toString() => r'chatUnreadCountProvider';
}
