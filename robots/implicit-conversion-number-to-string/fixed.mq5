//+------------------------------------------------------------------+
//| The same robot, mended.
//| Turn the number into text yourself, with IntegerToString or
//| DoubleToString.
//| https://joshautomated.com/mql5-errors/implicit-conversion-number-to-string
//+------------------------------------------------------------------+
void OnTick()
  {
   string text = "Leverage 1:" + IntegerToString(AccountInfoInteger(ACCOUNT_LEVERAGE));
   Comment(text);
  }
