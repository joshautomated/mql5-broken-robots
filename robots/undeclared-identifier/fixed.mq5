//+------------------------------------------------------------------+
//| The same robot, mended.
//| MetaEditor does not know the name in quotes. It is spelt
//| differently somewhere, lives inside other brackets, or comes
//| from MetaTrader 4.
//| https://joshautomated.com/mql5-errors/undeclared-identifier
//+------------------------------------------------------------------+
input double LotSize = 0.10;

void OnTick()
  {
   if(PositionsTotal() == 0)
      Print("The next trade has ", LotSize, " lots");
  }
