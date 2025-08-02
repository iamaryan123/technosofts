import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:technosofts/widgets/custom_button.dart';

class CustomDialog {
  static CustomDialog instance = CustomDialog();

  Future<T?> customDialogBuilder<T>(
    BuildContext context, {
    Widget? child,
    String heading = "",
    String content = "",
    String buttonText = "OK",
    Function? onPress,
    bool closeButton = true,
    bool isDismissible = true,
    Color? barrierColor,
    bool loading = false,
  }) async {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
    );

    return showDialog(
      barrierDismissible: isDismissible,
      barrierColor: barrierColor ?? Colors.black.withOpacity(0.8),
      context: context,
      builder: (context) {
        bool isLoading = false;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 15),
              contentPadding: const EdgeInsets.all(0),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20),
                ),
              ),
              content: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    closeButton
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const SizedBox.shrink(),
                                IconButton(
                                  padding: const EdgeInsets.all(0),
                                  splashRadius: 20,
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: Icon(
                                    Icons.close_rounded,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                    closeButton
                        ? const SizedBox.shrink()
                        : const SizedBox(
                            height: 20,
                          ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          heading != ""
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 15),
                                  child: Text(
                                    heading,
                                    textAlign: TextAlign.center,
                                    textScaleFactor: 1,
                                    style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                )
                              : const SizedBox.shrink(),
                          content != ""
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 30),
                                  child: Text(
                                    content,
                                    textAlign: TextAlign.center,
                                    textScaleFactor: 1,
                                    style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 14),
                                  ),
                                )
                              : const SizedBox.shrink(),
                          child == null
                              ? const SizedBox.shrink()
                              : SingleChildScrollView(
                                  child: child,
                                ),
                          onPress == null
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: const EdgeInsets.only(
                                    left: 50,
                                    right: 50,
                                    top: 20,
                                  ),
                                  child: CustomButton(
                                    onPress: () async {
                                      if (loading) {
                                        setState(() {
                                          isLoading = true;
                                        });
                                        await onPress();
                                        setState(() {
                                          isLoading = false;
                                        });
                                      } else {
                                        onPress();
                                      }
                                    },
                                    text: buttonText,
                                  ),
                                ),
                          const SizedBox(
                            height: 20,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
