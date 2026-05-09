double convertCurrency(double amountInINR, String currency) {
  switch (currency) {
    case "USD":
      return amountInINR / 83.2; // more accurate
    case "EUR":
      return amountInINR / 90;
    default:
      return amountInINR; // INR
  }
}