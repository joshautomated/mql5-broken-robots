//+------------------------------------------------------------------+
//| The same robot, mended.
//| One curly bracket is missing. Every { needs its }.
//| https://joshautomated.com/mql5-errors/unexpected-end-of-program
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() == 0)
     {
      Print("No open trade");
     }
  }
