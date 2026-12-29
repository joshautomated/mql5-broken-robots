//+------------------------------------------------------------------+
//| The same robot, mended.
//| The account ran out of money, the tester closed the trade and
//| stopped on that day.
//| https://joshautomated.com/mql5-errors/stop-out-occurred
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
   trade.Sell(0.01, _Symbol, 0, ask + 20.0);      // small, and with a stop
  }
