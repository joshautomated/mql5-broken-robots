//+------------------------------------------------------------------+
//| The same robot, mended.
//| MarketInfo is gone. SymbolInfoDouble and SymbolInfoInteger
//| answer the same questions.
//| https://joshautomated.com/mql5-errors/marketinfo-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   long spread = SymbolInfoInteger(_Symbol, SYMBOL_SPREAD);
   double minimum = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   Print(spread, " ", minimum);
  }
