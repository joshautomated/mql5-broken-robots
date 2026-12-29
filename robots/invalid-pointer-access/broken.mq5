//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: invalid pointer access in 'robot.mq5' (6,4)
//| https://joshautomated.com/mql5-errors/invalid-pointer-access
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade *trade;

void OnTick()
  {
   trade.Buy(0.10);
  }
