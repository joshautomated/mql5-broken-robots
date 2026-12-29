//+------------------------------------------------------------------+
//| The same robot, mended.
//| OnTick gives nothing back. Write return; without the zero.
//| https://joshautomated.com/mql5-errors/void-function-returns-a-value
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() > 0)
      return;
   Print("Nothing open");
  }
