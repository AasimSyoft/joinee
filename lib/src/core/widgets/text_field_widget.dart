import 'package:flutter/services.dart';

import '../../../common_libs.dart';

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({
    required this.textEditingController,
    required this.hintText,
    required this.labelText,
    super.key,
    this.prefixIcon,
    this.prefix,
    this.obscureText = false,
    this.onChanged,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.isReadOnly = false,
    this.inputFormatter,
    this.maxLength,
    this.maxLine,
    this.minLines = 1,
    this.onTap,
    this.autofillHints,
    this.onSubmitted,
    this.textInputAction = TextInputAction.next,
  });
  final TextEditingController textEditingController;
  final String hintText;
  final String labelText;
  final IconData? prefixIcon;
  final Widget? prefix;
  final bool obscureText;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool isReadOnly;
  final List<TextInputFormatter>? inputFormatter;
  final int? maxLength;
  final int? maxLine;
  final int minLines;
  final VoidCallback? onTap;
  final Iterable<String>? autofillHints;
  final void Function(String)? onSubmitted;
  final TextInputAction textInputAction;

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  final ValueNotifier<bool> _obscureText = ValueNotifier(true);

  @override
  void initState() {
    _obscureText.value = widget.obscureText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ValueListenableBuilder<bool>(
      valueListenable: _obscureText,
      builder: (context, value, child) {
        return Semantics(
          label: widget.labelText,
          hint: widget.hintText,
          textField: true,
          child: TextFormField(
            controller: widget.textEditingController,
            decoration: InputDecoration(
              suffixIcon: widget.obscureText
                  ? IconButton(
                      icon: Icon(
                        value ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        _obscureText.value = !_obscureText.value;
                      },
                    )
                  : null,
              labelText: widget.labelText,
              hintText: widget.hintText,
              labelStyle: context.textTheme.bodyMedium,
              hintStyle: context.textTheme.bodyMedium!.copyWith(
                color: theme.colorScheme.primaryContainer,
              ),
              // floatingLabelBehavior: FloatingLabelBehavior.never,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: theme.colorScheme.primary,
                  width: 0.5,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: theme.colorScheme.primary,
                  width: 0.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.colorScheme.primary),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.colorScheme.error),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.colorScheme.error),
              ),
              isDense: true,
              filled: true,
              fillColor: theme.colorScheme.surface,
              counter: const SizedBox.shrink(),
            ),
            obscureText: widget.obscureText && value,
            onChanged: widget.onChanged,
            validator: widget.validator,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            autovalidateMode: AutovalidateMode.onUnfocus,
            readOnly: widget.isReadOnly,
            inputFormatters: widget.inputFormatter,
            maxLength: widget.maxLength,
            minLines: widget.minLines,
            maxLines: widget.obscureText ? 1 : widget.maxLine,
            onTap: widget.onTap,
            onFieldSubmitted: widget.onSubmitted,
            autofillHints: widget.autofillHints,
          ),
        );
      },
    );
  }
}
