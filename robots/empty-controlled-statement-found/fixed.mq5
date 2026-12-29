//+------------------------------------------------------------------+
//| The same robot, mended.
//| There is a semicolon right after the if. The condition then
//| controls nothing, and the next line always runs.
//| https://joshautomated.com/mql5-errors/empty-controlled-statement-found
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.Buy(0.10);
  }
