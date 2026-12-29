//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 356: event handling function not found
//| https://joshautomated.com/mql5-errors/event-handling-function-not-found
//+------------------------------------------------------------------+
double Spread()
  {
   return(SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID));
  }
