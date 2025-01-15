// ignore_for_file: use_build_context_synchronously

part of '../agbofy.dart';

Future<T?> alert<T>({
  String? title,
  TargetPlatform? alertStyle,
  String? loadingMessage,
  double? loadingValue,
  bool showLoading = false,
  Widget? content,
  String? cancelLabel,
  bool hideCancelButton = false,
  String? submitLabel,
  double? width,
  double? height,
  FutureOr<dynamic> Function(ValueNotifier<double?> loading)? onSubmit,
  Future Function()? onCancel,
  required BuildContext context,
}) async {
  bool isIOS = (alertStyle ?? defaultTargetPlatform) == TargetPlatform.iOS;
  if(showLoading){
    loadingValue = loadingValue ?? 0;
  }
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      final loading = ValueNotifier<double?>(loadingValue);
      var autoSubmit = loadingValue != null;
      return ValueListenableBuilder(
          valueListenable: loading,
          builder: (context, value, child) {
            if (autoSubmit && onSubmit != null) {
              autoSubmit = false; // reset
              thread(() async {
                dynamic quit;
                loading.value = 0;
                quit = await onSubmit(loading);
                if(quit!= null && quit is bool && quit == false) return;
                if (quit == null ||
                    (quit is bool && quit == true) ||
                    (quit is T)) {
                  Navigator.of(context).pop(quit is T ? quit : null);
                }
              });
            }
            Widget contentAlert = Builder(
              builder: (context) {
                return Container(
                  // height: (value == null ? height : null),// ?? (value!= null ? 50 : 20),
                  width: width,
                  constraints: BoxConstraints.loose(Size( width?? MediaQuery.of(context).size.width *0.6, height?? MediaQuery.of(context).size.width *0.3)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      if (value == null && content != null)
                        Expanded(
                          child: content,
                        ),
                      if (value != null)
                        Expanded(
                          child: Center(
                            child: SizedBox.square(
                              dimension: 32,
                              child: CircularProgressIndicator(
                                value: value == 0 ? null : (value / 100),
                              ),
                            ),
                          ),
                        ),
                      if (value != null)
                        Text(
                          "${loadingMessage ?? 'Loading'} ... ${value == 0 ? "" : ("${value.toInt()}%")}",
                        ),
                    ],
                  ),
                );
              }
            );
            if (isIOS) {
              return CupertinoAlertDialog(
                title: value == null && title != null ? Text(title) : null,
                content: contentAlert,
                actions: value != null
                    ? []
                    : <Widget>[
                        if (onSubmit != null)
                          CupertinoDialogAction(
                            onPressed: () async {
                              dynamic quit;
                              loading.value = 0;
                              quit = await onSubmit(loading);
                              if(quit!= null && quit is bool && quit == false) return;
                              if (quit == null ||
                                  (quit is bool && quit == true) ||
                                  (quit is T)) {
                                Navigator.of(context)
                                    .pop(quit is T ? quit : null);
                              }
                            },
                            child: Text(
                              submitLabel ?? "OK",
                            ),
                          ),
                      if(!hideCancelButton || onSubmit == null )
                        CupertinoDialogAction(
                          child: Text(
                            cancelLabel ?? "Annuler",
                          ),
                          onPressed: () async {
                            dynamic quit;
                            if (onCancel != null) {
                              quit = await onCancel();
                            }
                            if (quit == null || quit is bool && quit == true) {
                              Navigator.of(context).pop();
                            }
                          },
                        ),
                      ].reversed.toList(),
              );
            }
            return AlertDialog(
              title: value == null && title != null ? Text(title) : null,
              content: contentAlert,
              actions: value != null
                  ? null
                  : <Widget>[
                      if (onSubmit != null)
                        FilledButton(
                          onPressed: () async {
                            dynamic quit;
                            loading.value = 0;
                            quit = await onSubmit(loading);
                            if(quit!= null && quit is bool && quit == false) return;
                            if (quit == null ||
                                (quit is bool && quit == true) ||
                                (quit is T)) {
                              Navigator.of(context)
                                  .pop(quit is T ? quit : null);
                            }
                          },
                          child: Text(
                            submitLabel ?? "OK",
                          ),
                        ),
                      if(!hideCancelButton || onSubmit == null )
                      TextButton(
                        child: Text(
                          cancelLabel ?? "Fermer",
                        ),
                        onPressed: () async {
                          dynamic quit;
                          if (onCancel != null) {
                            quit = await onCancel();
                          }
                          if (quit == null || quit is bool && quit == true) {
                            Navigator.of(context).pop();
                          }
                        },
                      ),
                    ].reversed.toList(),
            );
          });
    },
  );
}
