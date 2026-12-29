//+------------------------------------------------------------------+
//| The same robot, mended.
//| PositionModify wants the stop and the target, every time. To
//| keep the target, give it back unchanged.
//| https://joshautomated.com/mql5-errors/positionmodify-wrong-parameters-count
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionSelect(_Symbol))
      trade.PositionModify(_Symbol, SymbolInfoDouble(_Symbol, SYMBOL_BID) - 10.0, PositionGetDouble(POSITION_TP));
  }
