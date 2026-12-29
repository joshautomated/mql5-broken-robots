//+------------------------------------------------------------------+
//| The same robot, mended.
//| The file has no OnTick, OnInit or other door through which
//| MetaTrader could start it.
//| https://joshautomated.com/mql5-errors/event-handling-function-not-found
//+------------------------------------------------------------------+
double Spread()
  {
   return(SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID));
  }

void OnTick()
  {
   Print(Spread());
  }
