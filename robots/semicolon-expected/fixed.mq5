//+------------------------------------------------------------------+
//| The same robot, mended.
//| The semicolon is missing at the end of the line before the one
//| MetaEditor points at.
//| https://joshautomated.com/mql5-errors/semicolon-expected
//+------------------------------------------------------------------+
int Signal()
  {
   return(1);
  }

void OnTick()
  {
   Print(Signal());
  }
