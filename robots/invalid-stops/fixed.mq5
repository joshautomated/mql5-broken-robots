//+------------------------------------------------------------------+
//| The same robot, mended.
//| A buy has its stop below the price and its target above. A sell
//| is the other way round, and both need some distance.
//| https://joshautomated.com/mql5-errors/invalid-stops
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
   trade.Buy(0.10, _Symbol, ask, ask - 5.0, ask + 10.0);   // a buy: stop below, target above
  }
