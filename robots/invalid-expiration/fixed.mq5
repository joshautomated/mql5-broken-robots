//+------------------------------------------------------------------+
//| The same robot, mended.
//| The time at which the order should end lies in the past, or the
//| broker does not take an end time at all.
//| https://joshautomated.com/mql5-errors/invalid-expiration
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
   trade.BuyLimit(0.10, ask - 20.0, _Symbol, 0, 0, ORDER_TIME_SPECIFIED, TimeCurrent() + 6 * 3600);
  }
