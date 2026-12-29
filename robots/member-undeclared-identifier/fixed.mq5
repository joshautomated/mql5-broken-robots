//+------------------------------------------------------------------+
//| The same robot, mended.
//| The tool exists, the function you want from it does not. CTrade
//| buys with Buy, not with OpenBuy.
//| https://joshautomated.com/mql5-errors/member-undeclared-identifier
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.Buy(0.10);
  }
