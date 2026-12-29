//+------------------------------------------------------------------+
//| The same robot, mended.
//| A buy limit waits below the price, a buy stop above it. Put on
//| the wrong side, it is refused.
//| https://joshautomated.com/mql5-errors/invalid-price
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
   trade.BuyLimit(0.10, ask - 20.0, _Symbol);    // a limit to buy waits below the price
  }
