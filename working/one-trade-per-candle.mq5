// Only one trade per candle. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/one-trade-per-candle
#include <Trade/Trade.mqh>
CTrade trade;
datetime traded = 0;      // the candle we have traded in

bool MayTrade()
  {
   return(iTime(_Symbol, _Period, 0) != traded);
  }

void OnTick()
  {
   if(!MayTrade() || PositionsTotal() > 0)
      return;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   if(trade.Buy(0.10, _Symbol, ask, NormalizeDouble(ask - 300 * _Point, _Digits), NormalizeDouble(ask + 300 * _Point, _Digits)))
     {
      traded = iTime(_Symbol, _Period, 0);
      PrintFormat("Bought once in the candle of %s", TimeToString(traded));
     }
  }
