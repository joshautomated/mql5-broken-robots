//+------------------------------------------------------------------+
//| The same robot, mended.
//| The same name is created twice in one function. Leave the type
//| away the second time.
//| https://joshautomated.com/mql5-errors/variable-already-defined
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Print("Bid ", price);
   price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   Print("Ask ", price);
  }
