//+------------------------------------------------------------------+
//| The same robot, mended.
//| One round bracket was opened and never closed. Count them, or
//| take the extra one away.
//| https://joshautomated.com/mql5-errors/unbalanced-left-parenthesis
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() == 0 && AccountInfoDouble(ACCOUNT_EQUITY) > 1000)
      Print("Free to trade");
  }
