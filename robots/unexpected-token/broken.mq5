//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 149: ')' - unexpected token
//| MetaEditor says: error 154: semicolon expected
//| MetaEditor says: error 149: ')' - unexpected token
//| https://joshautomated.com/mql5-errors/unexpected-token
//+------------------------------------------------------------------+
void OnTick()
  {
   double spread = SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID));
   Print(spread);
  }
