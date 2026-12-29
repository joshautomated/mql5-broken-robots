//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'Lotsize'
//| https://joshautomated.com/mql5-errors/undeclared-identifier
//+------------------------------------------------------------------+
input double LotSize = 0.10;

void OnTick()
  {
   if(PositionsTotal() == 0)
      Print("The next trade has ", Lotsize, " lots");
  }
