import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef CopyValueBuilder = String Function();
typedef PasteCallback = void Function(String? pastedText);

class CopyToClipboardButton extends StatelessWidget {
  /// Either provide [text] OR [valueBuilder]
  final String? text;
  final CopyValueBuilder? valueBuilder;
  final String snackbarMessage;
  final VoidCallback? onCopied;
  final Widget? child;

  const CopyToClipboardButton({
    super.key,
    this.text,
    this.valueBuilder,
    this.snackbarMessage = 'Copied',
    this.onCopied,
    this.child,
  }) : assert(
          text != null || valueBuilder != null,
          'Provide either text or valueBuilder',
        );

  Future<void> _copy(BuildContext context) async {
    final value = valueBuilder != null ? valueBuilder!() : text!;
    await Clipboard.setData(ClipboardData(text: value));

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(snackbarMessage)),
      );
    }
    onCopied?.call();
  }

  @override
  Widget build(BuildContext context) {
    return child ??
        TextButton.icon(
          onPressed: () => _copy(context),
          icon: const Icon(Icons.copy),
          label: const Text('Copy'),
        );
  }
}

class PasteFromClipboardButton extends StatelessWidget {
  final PasteCallback onPasted;
  final String snackbarMessage;
  final VoidCallback? onPasteAttempted;
  final Widget? child;

  const PasteFromClipboardButton({
    super.key,
    required this.onPasted,
    this.snackbarMessage = 'Pasted',
    this.onPasteAttempted,
    this.child,
  });

  Future<void> _paste(BuildContext context) async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final pastedText = data?.text;
    onPasted(pastedText);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(snackbarMessage)),
      );
    }
    onPasteAttempted?.call();
  }

  @override
  Widget build(BuildContext context) {
    return child ??
        TextButton.icon(
          onPressed: () => _paste(context),
          icon: const Icon(Icons.paste),
          label: const Text('Paste'),
        );
  }
}
