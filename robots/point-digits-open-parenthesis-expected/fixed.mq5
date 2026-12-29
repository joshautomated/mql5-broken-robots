//+------------------------------------------------------------------+
//| The same robot, mended.
//| Write _Point and _Digits, with the underscore. Point and Digits
//| without brackets are MetaTrader 4.
//| https://joshautomated.com/mql5-errors/point-digits-open-parenthesis-expected
//+------------------------------------------------------------------+
void OnTick()
  {
   double pip = _Point * 10;
   double price = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_ASK), _Digits);
   Print(price + pip);
  }
