//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 125: variable already defined
//| https://joshautomated.com/mql5-errors/variable-already-defined
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Print("Bid ", price);
   double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   Print("Ask ", price);
  }
