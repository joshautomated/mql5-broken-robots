//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: warning 69: empty controlled statement found
//| https://joshautomated.com/mql5-errors/empty-controlled-statement-found
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionsTotal() == 0);
      trade.Buy(0.10);
  }
