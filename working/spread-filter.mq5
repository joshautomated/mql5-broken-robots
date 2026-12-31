// Current spread, and a limit for it. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/spread-filter
input int MaxSpread = 40;     // points

bool SpreadIsFine()
  {
   return(SymbolInfoInteger(_Symbol, SYMBOL_SPREAD) <= MaxSpread);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);

   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK), bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double cost = 0;
   if(!OrderCalcProfit(ORDER_TYPE_BUY, _Symbol, 1.0, ask, bid, cost))
      return;
   PrintFormat("Spread %d points, %.2f for one lot, %s", SymbolInfoInteger(_Symbol, SYMBOL_SPREAD), -cost, SpreadIsFine() ? "fine" : "too wide");
  }
