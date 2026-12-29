//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 132: open parenthesis expected
//| MetaEditor says: error 132: open parenthesis expected
//| https://joshautomated.com/mql5-errors/point-digits-open-parenthesis-expected
//+------------------------------------------------------------------+
void OnTick()
  {
   double pip = Point * 10;
   double price = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_ASK), Digits);
   Print(price + pip);
  }
