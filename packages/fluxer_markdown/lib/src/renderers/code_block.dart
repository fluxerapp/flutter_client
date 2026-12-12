import 'package:flutter/services.dart';
import 'package:flutter_highlight/themes/github.dart';
import 'package:flutter_highlight/themes/vs2015.dart';
import 'package:fluxer_markdown/src/config/fluxer_markdown_config.dart';
import 'package:fluxer_markdown/src/utils/ansi_palette.dart';
import 'package:fluxer_markdown/src/utils/code_block_highlight.dart';
import 'package:fluxer_markdown/src/utils/highlight_languages.dart';
import 'package:fluxer_markdown/src/utils/markup_spacing.dart';
import 'package:fluxer_markdown/src/utils/monospace_text_style.dart';
import 'package:fluxer_markdown/src/widgets/ansi_code_text.dart';
import 'package:katex/katex.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

final RegExp _kLatexControlSequence = RegExp(r'\\[a-zA-Z]+');

bool _isValidLatexContent(String code) {
  if (code.length > 1024) {
    return false;
  }
  return _kLatexControlSequence.allMatches(code).length <= 64;
}

bool _isLatexLanguage(String language) {
  return language == 'latex' || language == 'tex' || language == 'katex';
}

class FluxerCodeBlockWidget extends StatelessWidget {
  const FluxerCodeBlockWidget({
    required this.element,
    required this.isDark,
    required this.baseStyle,
    this.codeTextStyle,
    this.codeBackgroundColor,
    this.onCopyCode,
    this.ansiPalette,
    super.key,
  });

  final md.Element element;
  final bool isDark;
  final TextStyle baseStyle;
  final TextStyle? codeTextStyle;
  final Color? codeBackgroundColor;
  final FluxerCodeCopyHandler? onCopyCode;
  final AnsiPalette? ansiPalette;

  static const _kPadding = EdgeInsets.all(FluxerMarkupSpacing.codePadding);
  static const _kRadius = BorderRadius.all(Radius.circular(4));

  @override
  Widget build(BuildContext context) {
    final rawClass = (element.attributes['class'] ?? '').trim();
    final rawLang = rawClass.startsWith('language-')
        ? rawClass.replaceFirst('language-', '').toLowerCase()
        : '';
    var code = element.textContent;
    if (code.endsWith('\n')) {
      code = code.substring(0, code.length - 1);
    }

    final bgColor = isDark
        ? (vs2015Theme['root']?.backgroundColor ??
              Theme.of(context).colorScheme.surfaceContainerHighest)
        : (githubTheme['root']?.backgroundColor ??
              Theme.of(context).colorScheme.surfaceContainerHighest);

    if (_isLatexLanguage(rawLang)) {
      Widget plainCode() {
        final TextStyle monoStyle = codeTextStyleFrom(
          baseStyle,
          codeTextStyle: codeTextStyle,
        );
        return _FluxerCodeBlockWithCopy(
          code: code,
          onCopyCode: onCopyCode,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(color: bgColor, borderRadius: _kRadius),
            padding: _kPadding,
            child: Text(code, style: monoStyle),
          ),
        );
      }

      if (!_isValidLatexContent(code)) {
        return plainCode();
      }
      final Color textColor =
          baseStyle.color ?? Theme.of(context).colorScheme.onSurface;
      final TextStyle monoStyle = codeTextStyleFrom(
        baseStyle,
        codeTextStyle: codeTextStyle,
        color: textColor,
      );
      return _FluxerCodeBlockWithCopy(
        code: code,
        onCopyCode: onCopyCode,
        child: _FluxerLatexCodeBlockBody(
          math: Math(
            code,
            displayMode: true,
            fontSize: FluxerMarkupSpacing.rem(0.75),
            color: textColor,
            onError: (context, error) => Text(code, style: monoStyle),
          ),
          bgColor: codeBackgroundColor ?? bgColor,
        ),
      );
    }

    if (rawLang == 'ansi') {
      final TextStyle monoStyle = codeTextStyleFrom(
        baseStyle,
        codeTextStyle: codeTextStyle,
      );
      final AnsiPalette palette =
          ansiPalette ?? AnsiPalette.fallback(isDark: isDark);
      return _FluxerCodeBlockWithCopy(
        code: code,
        onCopyCode: onCopyCode,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(color: bgColor, borderRadius: _kRadius),
          padding: _kPadding,
          child: AnsiCodeText(
            code: code,
            baseStyle: monoStyle,
            palette: palette,
          ),
        ),
      );
    }

    final knownLang = kFluxerMarkdownLanguages.containsKey(rawLang)
        ? rawLang
        : null;

    final TextStyle monoStyle = codeTextStyleFrom(
      baseStyle,
      codeTextStyle: codeTextStyle,
    );

    final Widget codeBody;
    if (knownLang == null) {
      codeBody = Container(
        width: double.infinity,
        decoration: BoxDecoration(color: bgColor, borderRadius: _kRadius),
        padding: _kPadding,
        child: Text(code, style: monoStyle),
      );
    } else {
      codeBody = FluxerHighlightedCode(
        code: code,
        language: knownLang,
        isDark: isDark,
        textStyle: monoStyle,
        backgroundColor: bgColor,
        padding: _kPadding,
      );
    }

    return _FluxerCodeBlockWithCopy(
      code: code,
      onCopyCode: onCopyCode,
      child: codeBody,
    );
  }
}

class _FluxerLatexCodeBlockBody extends StatelessWidget {
  const _FluxerLatexCodeBlockBody({required this.math, required this.bgColor});

  final Widget math;
  final Color bgColor;

  static const _kRadius = BorderRadius.all(Radius.circular(4));
  static final EdgeInsets _kPadding = EdgeInsets.all(
    FluxerMarkupSpacing.rem(0.75),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: bgColor, borderRadius: _kRadius),
      padding: _kPadding,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double minWidth = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : 0;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            primary: false,
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: minWidth),
              child: Center(child: math),
            ),
          );
        },
      ),
    );
  }
}

// The thumb flashes when the table comes on screen because mobile scrollbars
// stay hidden until scrolled. It ignores touches, since a thin thumb is easy
// to grab by accident while scrolling the chat.

class _FluxerCodeBlockWithCopy extends StatelessWidget {
  const _FluxerCodeBlockWithCopy({
    required this.code,
    required this.child,
    this.onCopyCode,
  });

  final String code;
  final Widget child;
  final FluxerCodeCopyHandler? onCopyCode;

  static const _kRadius = BorderRadius.all(Radius.circular(4));

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final copyLabel = MaterialLocalizations.of(context).copyButtonLabel;
    return ClipRRect(
      borderRadius: _kRadius,
      child: Stack(
        children: [
          SizedBox(width: double.infinity, child: child),
          Positioned(
            top: 8,
            right: 8,
            child: Tooltip(
              message: copyLabel,
              child: GestureDetector(
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: code));
                  if (!context.mounted) {
                    return;
                  }
                  onCopyCode?.call(context, code);
                },
                child: PhosphorIcon(
                  PhosphorIconsFill.clipboard,
                  size: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
