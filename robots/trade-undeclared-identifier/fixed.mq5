//+------------------------------------------------------------------+
//| The same robot, mended.
//| Two lines at the top of the file are missing: the include, and
//| the object itself.
//| https://joshautomated.com/mql5-errors/trade-undeclared-identifier
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.Buy(0.10);
  }
