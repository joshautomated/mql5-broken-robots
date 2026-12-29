//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'OrderClose'
//| MetaEditor says: error 149: ',' - unexpected token
//| MetaEditor says: error 152: 'ticket' - some operator expected
//| https://joshautomated.com/mql5-errors/orderclose-undeclared-identifier
//+------------------------------------------------------------------+
void CloseIt(int ticket, double lots)
  {
   OrderClose(ticket, lots, SymbolInfoDouble(_Symbol, SYMBOL_BID), 3);
  }

void OnTick()
  {
   CloseIt(12345, 0.10);
  }
