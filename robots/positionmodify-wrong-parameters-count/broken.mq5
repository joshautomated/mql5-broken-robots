//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 199: wrong parameters count, 2 passed, but 3 requires
//| MetaEditor says: error 199: wrong parameters count, 2 passed, but 3 requires
//| https://joshautomated.com/mql5-errors/positionmodify-wrong-parameters-count
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionSelect(_Symbol))
      trade.PositionModify(_Symbol, SymbolInfoDouble(_Symbol, SYMBOL_BID) - 10.0);
  }
