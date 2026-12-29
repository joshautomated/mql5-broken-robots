//+------------------------------------------------------------------+
//| The same robot, mended.
//| The lot must be at least the smallest the broker takes, and a
//| whole number of steps.
//| https://joshautomated.com/mql5-errors/invalid-volume
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   static bool sent = false;
   if(sent)
      return;
   sent = true;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double lots = 0.001;
   double low  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   lots = MathMax(low, MathFloor(lots / step) * step);
   trade.Buy(lots, _Symbol, ask);
  }
