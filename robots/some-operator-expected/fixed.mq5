//+------------------------------------------------------------------+
//| The same robot, mended.
//| Two words stand next to each other and one of them is not known.
//| Nearly always it is a typing mistake.
//| https://joshautomated.com/mql5-errors/some-operator-expected
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Print(price);
  }
