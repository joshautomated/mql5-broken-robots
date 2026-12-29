//+------------------------------------------------------------------+
//| The same robot, mended.
//| The names are written out now: DoubleToString, TimeToString,
//| StringToDouble, StringToTime.
//| https://joshautomated.com/mql5-errors/doubletostr-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Comment("Price " + DoubleToString(price, _Digits) + " at " + TimeToString(TimeCurrent()));
  }
