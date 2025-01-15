part of 'agbofy.dart';

/// Signature for a function that builds a widget from a empty value.
typedef EmptyWidgetBuilder = Widget Function(
    BuildContext context, bool isClosed);

/// Signature for a function that builds a widget from a value.
typedef ValueBuilderFn<T> = Widget Function(BuildContext context, T value);

/// Signature for a function that builds a widget from an exception.
typedef ErrorBuilderFn = Widget Function(
    BuildContext context, Object error, StackTrace? stackTrace);

/// Signature for a function that reports a flutter error, e.g. [FlutterError.reportError].
typedef ErrorReporterFn = void Function(FlutterErrorDetails details);

/// A Widget that builds depending on the state of a [Future] or [Stream].
///
/// AsyncBuilder must be given either a [future] or [stream], not both.
///
/// This is similar to [FutureBuilder] and [StreamBuilder] but accepts separate
/// callbacks for each state. Just like the built in builders, the [future] or
/// [stream] should not be created at build time because it would restart
/// every time the ancestor is rebuilt.
///
/// If [stream] is an rxdart [ValueStream] with an existing value, that value
/// will be available on the first build. Otherwise when no data is available
/// this builds either [waiting] if provided, or [builder] with a null value.
///
/// If [initial] is provided, it is used in place of the value before one is
/// available.
///
/// If [retain] is true, the current value is retained when the [stream] or
/// [future] instances change. Otherwise when [retain] is false or omitted, the
/// value is reset.
///
/// If the asynchronous operation completes with an error this builds [error].
/// If [error] is not provided [reportError] is called with the [FlutterErrorDetails].
///
/// When [stream] closes and [closed] is provided, [closed] is built with the
/// last value emitted.
///
/// If [pause] is true, the [StreamSubscription] used to listen to [stream] is
/// paused.
///
/// Example using [future]:
///
/// ```dart
/// AsyncBuilder<String>(
///   future: myFuture,
///   waiting: (context) => Text('Loading...'),
///   builder: (context, value) => Text('$value'),
///   error: (context, error, stackTrace) => Text('Error! $error'),
/// )
/// ```
///
/// Example using [stream]:
///
/// ```dart
/// AsyncBuilder<String>(
///   stream: myStream,
///   waiting: (context) => Text('Loading...'),
///   builder: (context, value) => Text('$value'),
///   error: (context, error, stackTrace) => Text('Error! $error'),
///   closed: (context, value) => Text('$value (closed)'),
/// )
/// ```
class AsyncBuilder<T> extends StatefulWidget {
  /// The builder that should be called when no data is available.
  final WidgetBuilder? waiting;

  /// The builder that should be called when data is empty or null.
  final EmptyWidgetBuilder? empty;

  /// The default value builder for handle empty value define empty builder.
  final ValueBuilderFn<T> builder;

  /// The builder that should be called when an error was thrown by the future
  /// or stream.
  final ErrorBuilderFn? error;

  /// The builder that should be called when the stream is closed.
  final ValueBuilderFn<T>? closed;

  /// If provided, this is the future the widget listens to.
  final Future<T>? future;

  /// If provided, this is the stream the widget listens to.
  final Stream<T>? stream;

  /// The initial value used before one is available.
  final FutureOr<T?> initial;

  /// Whether or not the current value should be retained when the [stream] or
  /// [future] instances change.
  final bool retain;

  /// Whether or not to suppress printing errors to the console.
  final bool silent;

  /// Whether or not to pause the stream subscription.
  final bool pause;

  /// If provided, overrides the function that prints errors to the console.
  final ErrorReporterFn reportError;

  /// Whether or not we should send a keep alive
  /// notification with [AutomaticKeepAliveClientMixin].
  final bool keepAlive;

  /// Creates a widget that builds depending on the state of a [Future] or [Stream].
  const AsyncBuilder({
    super.key,
    this.empty,
    this.waiting,
    required this.builder,
    this.error,
    this.closed,
    this.future,
    this.stream,
    this.initial,
    this.retain = false,
    this.pause = false,
    bool? silent,
    this.keepAlive = false,
    ErrorReporterFn? reportError,
  })  : silent = silent ?? error != null,
        reportError = reportError ?? FlutterError.reportError,
        assert(!((future != null) && (stream != null)),
            'AsyncBuilder should be given either a stream or future'),
        assert(future == null || closed == null,
            'AsyncBuilder should not be given both a future and closed builder');

  @override
  State<StatefulWidget> createState() => _AsyncBuilderState<T>();
}

class _AsyncBuilderState<T> extends State<AsyncBuilder<T>>
    with AutomaticKeepAliveClientMixin {
  T? _lastValue;
  Object? _lastError;
  StackTrace? _lastStackTrace;
  bool _hasFired = false;
  bool _hasInit = false;
  T? _initial;
  bool _isClosed = false;
  StreamSubscription<T>? _subscription;

  void _cancel() {
    if (!widget.retain) {
      _lastValue = null;
      _lastError = null;
      _lastStackTrace = null;
      _hasFired = false;
    }
    _isClosed = false;
    _subscription?.cancel();
    _subscription = null;
  }

  void _handleError(Object error, StackTrace? stackTrace) {
    _lastError = error;
    _lastStackTrace = stackTrace;
    if (widget.error != null && mounted) {
      setState(() {});
    }
    if (!widget.silent) {
      widget.reportError(FlutterErrorDetails(
        exception: error,
        stack: stackTrace ?? StackTrace.empty,
        context: ErrorDescription('While updating AsyncBuilder'),
      ));
    }
  }

  Future<T?> _getInitValue() async {
    return await widget.initial;
  }
  void _initFuture() {
    _cancel();
    final Future<T> future = widget.future!;
    future.then((T value) {
      if (future != widget.future || !mounted) return; // Skip if future changed
      setState(() {
        _lastValue = value;
        _hasFired = true;
      });
    }, onError: _handleError);
  }

  void _updatePause() {
    if (_subscription != null) {
      if (widget.pause && !_subscription!.isPaused) {
        _subscription!.pause();
      } else if (!widget.pause && _subscription!.isPaused) {
        _subscription!.resume();
      }
    }
  }

  void _initStream() {
    _cancel();
    final Stream<T> stream = widget.stream!;
    var skipFirst = false;
    _subscription = stream.listen(
      (T event) {
        if (skipFirst) {
          skipFirst = false;
          return;
        }
        setState(() {
          _hasFired = true;
          _lastValue = event;
        });
      },
      onDone: () {
        _isClosed = true;
        if (widget.closed != null) {
          setState(() {});
        }
      },
      onError: _handleError,
    );
  }

  @override
  void initState() {
    super.initState();
    _getInitValue().then((value){
      _initial = value;
      _hasInit = true;
      setState(() {
        if (widget.future != null) {
          _initFuture();
        } else if (widget.stream != null) {
          _initStream();
          _updatePause();
        }
      });
    }).catchError((error){
      _handleError(error, StackTrace.current);
    });
  }

  @override
  void didUpdateWidget(AsyncBuilder<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.future != null) {
      if (widget.future != oldWidget.future) _initFuture();
    } else if (widget.stream != null) {
      if (widget.stream != oldWidget.stream) _initStream();
    } else {
      _cancel();
    }
    _updatePause();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (_lastError != null && widget.error != null) {
      return widget.error!(context, _lastError!, _lastStackTrace);
    }

    if (!_hasInit || (!_hasInit && !_hasFired)) {
      return widget.waiting?.call(context) ?? const Center(child: SizedBox.square(dimension: 32,child: CircularProgressIndicator(),),);
    }
    if (((_lastValue == null || _lastValue!.isEmpty) &&
        (_initial == null || _initial!.isEmpty))) {
      return widget.empty?.call(context, _isClosed) ?? const SizedBox.shrink();
    }
    if (_isClosed && widget.closed != null) {
      return widget.closed!(
          context, (_hasFired ? _lastValue : _initial) as T);
    }

    return widget.builder(
        context, (_hasFired ? _lastValue : _initial) as T);
  }

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => widget.keepAlive;
}

extension WidgetForStream<T> on Stream<T> {
  Widget widget({

    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<T> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<T>? closed,

    /// The initial value used before one is available.
    FutureOr<T?> initial,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// Whether or not to pause the stream subscription.
    bool pause = false,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = true,
  }) {
    return AsyncBuilder<T>(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      stream: asBroadcastStream(),
      initial: initial,
      silent: silent,
      pause: pause,
      reportError: reportError,
      keepAlive: keepAlive,
      retain: true,
    );
  }
}

extension WidgetForStreamController<T> on StreamController<T> {
  Widget widget({
    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<T> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<T>? closed,

    /// The initial value used before one is available.
    FutureOr<T?> initial,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// Whether or not to pause the stream subscription.
    bool pause = false,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = true,
  }) {
    return AsyncBuilder<T>(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      stream: stream.asBroadcastStream(),
      initial: initial,
      silent: silent,
      pause: pause,
      reportError: reportError,
      keepAlive: keepAlive,
      retain: true,
    );
  }
}

extension WidgetForFuture<T> on Future<T> {
  Widget widget({
    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<T> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<T>? closed,

    /// The initial value used before one is available.
    FutureOr<T?> initial,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = true,
  }) {
    return AsyncBuilder<T>(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      future: this,
      initial: initial,
      silent: silent,
      reportError: reportError,
      keepAlive: keepAlive,
      retain: true,
    );
  }
}

extension WidgetForCompleter<T> on Completer<T> {
  Widget widget({
    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<T> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<T>? closed,

    /// The initial value used before one is available.
    FutureOr<T?> initial,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = false,
  }) {
    return AsyncBuilder<T>(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      future: future,
      initial: initial,
      silent: silent,
      reportError: reportError,
      keepAlive: keepAlive,
      retain: true,
    );
  }
}

extension LiveStream<T extends ParseObject> on QueryBuilder<T> {
  Widget widget({
    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<List<T>> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<List<T>>? closed,

    /// The initial value used before one is available.
    List<T>? initial,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// Whether or not to pause the stream subscription.
    bool pause = false,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = true,
  }) {
    return live().widget(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      initial: initial,
      silent: silent,
      pause: pause,
      reportError: reportError,
      keepAlive: keepAlive,
    );
  }

  Stream<List<T>> live() {
    Subscription? subscription;
    late StreamController<List<T>> controller;
    controller = StreamController<List<T>>.broadcast(
      onListen: () async {
        if (subscription != null) return;
        final objects = <T>[];

        objects.addAll(await find());
        subscription =
            await _ParseConnection._liveQuery.client.subscribe(this);
        for (var element in LiveQueryEvent.values) {
          subscription!.on(element, (value) async {
          });
        }
        void delete(value) async {
          final index =
              objects.indexWhere((v) => v.objectId == value.objectId);
          if (index != -1) {
            objects.removeAt(index);
            controller.add(objects);
          }
        }

        void enter(T value) async {
          final index =
              objects.indexWhere((v) => v.objectId == value.objectId);
          if (index != -1) {
            objects[index] = value;
          } else {
            objects.add(value);
          }
          controller.add(objects);
        }

        subscription!.on(LiveQueryEvent.delete, delete);
        subscription!.on(LiveQueryEvent.leave, delete);
        subscription!.on(LiveQueryEvent.update, enter);
        subscription!.on(LiveQueryEvent.enter, enter);
        subscription!.on(LiveQueryEvent.create, (T value) async {
          objects.add(value);
          controller.add(objects);
        });
        subscription!.on(LiveQueryEvent.error, (error) async {
          controller.addError(error);
        });
        controller.add(objects);
      },
      onCancel: () {
        if (subscription != null) {
          _ParseConnection._liveQuery.client.unSubscribe(subscription!);
        }
      },
    );
    return controller.stream.asBroadcastStream();
  }
}

extension AgbofyStreamWidget<T> on AgbofyStream<T> {
  Widget widget({

    /// The initial value used before one is available.
    FutureOr<T?> initial,

    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<T> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<T>? closed,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = false,
  }) {
    return stream.widget(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      initial: initial,
      silent: silent,
      reportError: reportError,
      keepAlive: keepAlive,
    );
  }
}
extension ParseObjectWidget<T extends ParseObject> on T {
  Widget widget({
    /// The builder that should be called when no data is available.
    WidgetBuilder? waiting,

    /// The builder that should be called when data is empty or null.
    EmptyWidgetBuilder? empty,

    /// The default value builder for handle empty value define empty builder.
    required ValueBuilderFn<T> builder,

    /// The builder that should be called when an error was thrown by the future
    /// or stream.
    ErrorBuilderFn? error,

    /// The builder that should be called when the stream is closed.
    ValueBuilderFn<T>? closed,

    /// Whether or not to suppress printing errors to the console.
    bool silent = true,

    /// If provided, overrides the function that prints errors to the console.
    ErrorReporterFn? reportError,

    /// Whether or not we should send a keep alive
    /// notification with [AutomaticKeepAliveClientMixin].
    bool keepAlive = false,
  }) {
    return AsyncBuilder<T>(
      waiting: waiting,
      empty: empty,
      builder: builder,
      error: error,
      closed: closed,
      stream: Agbofy.watch<T>(parseClassName, objectId: objectId).transform<T>(
        StreamTransformer.fromHandlers(
          handleData: (data, sink) {
            if (data != null) {
              sink.add(data);
            }
          },
          handleError: (error, stackTrace, sink) {
            sink.addError(error);
          },
          handleDone: (sink) {
            sink.close();
          },
        ),
      ).stream,
      initial: this,
      silent: silent,
      reportError: reportError,
      keepAlive: keepAlive,
      retain: true,
    );
  }
}
