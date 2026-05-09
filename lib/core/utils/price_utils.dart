import '../constants/currency_rates.dart';
import '../state/currency_controller.dart';

double convertPrice(double basePrice) {
  final currency = CurrencyController.selectedCurrency.value;
  final rate = currencyRates[currency] ?? 1;
  return basePrice * rate;
}

String formatPrice(double basePrice) {
  final currency = CurrencyController.selectedCurrency.value;
  final converted = convertPrice(basePrice).toStringAsFixed(2);
  return "$currency $converted";
}
