//+------------------------------------------------------------------+
//| The same robot, mended.
//| OnTick runs on every tick, many times a minute. Without a check,
//| a true condition opens a trade every single time.
//| https://joshautomated.com/mql5-errors/ea-opens-too-many-trades
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   static datetime last = 0;
   datetime candle = iTime(_Symbol, _Period, 0);
   if(candle == last)
      return;                                   // one look per candle
   last = candle;
   if(PositionsTotal() > 0)
      return;                                   // one trade at a time
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
      trade.Buy(0.01, _Symbol, 0, SymbolInfoDouble(_Symbol, SYMBOL_BID) - 10.0, SymbolInfoDouble(_Symbol, SYMBOL_BID) + 10.0);
  }
