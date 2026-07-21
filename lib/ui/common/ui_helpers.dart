import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

const Widget verticalSpaceTiny = SizedBox(height: 5.0);
const Widget verticalSpaceSmall = SizedBox(height: 10.0);
const Widget verticalSpaceMedium = SizedBox(height: 25.0);
const Widget verticalSpaceLarge = SizedBox(height: 50.0);

const Widget horizontalSpaceTiny = SizedBox(width: 5.0);
const Widget horizontalSpaceSmall = SizedBox(width: 10.0);
const Widget horizontalSpaceMedium = SizedBox(width: 25.0);

double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;
double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;

final _currencyFormatter = NumberFormat('#,##0.00', 'en_US');
final _currencyNoDecimalFormatter = NumberFormat('#,##0', 'en_US');

extension CurrencyFormatting on num {
  String toCurrency({bool withSymbol = true, bool forceDecimals = true}) {
    final formatted = (forceDecimals || this % 1 != 0)
        ? _currencyFormatter.format(this)
        : _currencyNoDecimalFormatter.format(this);
    return withSymbol ? '₦$formatted' : formatted;
  }
}

String formatCurrency(num amount) {
  return amount.toCurrency(withSymbol: true, forceDecimals: true);
}

class CurrencyInputFormatter extends TextInputFormatter {
  final NumberFormat _formatter = NumberFormat('#,##0.##', 'en_US');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final String text = newValue.text;

    if (text.endsWith('.')) {
      final clean = text.substring(0, text.length - 1).replaceAll(',', '');
      if (clean.isEmpty) return newValue;
      final val = double.tryParse(clean);
      if (val != null) {
        final formatted = _formatter.format(val);
        return TextEditingValue(
          text: '$formatted.',
          selection: TextSelection.collapsed(offset: '$formatted.'.length),
        );
      }
    }

    final String cleanText = text.replaceAll(',', '');
    final double? number = double.tryParse(cleanText);

    if (number == null) {
      return oldValue;
    }

    String formattedText;
    if (cleanText.contains('.')) {
      final parts = cleanText.split('.');
      final intPart = double.tryParse(parts[0]) ?? 0;
      final formattedInt = _formatter.format(intPart);
      final decPart = parts.length > 1 ? parts[1] : '';
      formattedText = '$formattedInt.$decPart';
    } else {
      formattedText = _formatter.format(number);
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
