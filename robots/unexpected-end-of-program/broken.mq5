//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 161: unexpected end of program
//| MetaEditor says: error 133: unbalanced parentheses
//| https://joshautomated.com/mql5-errors/unexpected-end-of-program
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() == 0)
     {
      Print("No open trade");
  }
