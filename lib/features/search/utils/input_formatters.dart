import 'package:flutter/services.dart';

const int kChannelSearchInputMaxLength = 2048;

final RegExp _kLineBreakPattern = RegExp('[\r\n  ]');

List<TextInputFormatter> searchQueryInputFormatters() => <TextInputFormatter>[
  FilteringTextInputFormatter.deny(_kLineBreakPattern, replacementString: ' '),
  LengthLimitingTextInputFormatter(kChannelSearchInputMaxLength),
];
