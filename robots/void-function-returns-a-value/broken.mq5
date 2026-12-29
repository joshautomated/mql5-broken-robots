//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 167: 'void' function returns a value
//| https://joshautomated.com/mql5-errors/void-function-returns-a-value
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() > 0)
      return(0);
   Print("Nothing open");
  }
