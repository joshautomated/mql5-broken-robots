// VWAP of the day. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/vwap-of-the-day
double DayVwap()
  {
   MqlRates r[];
   int n = CopyRates(_Symbol, PERIOD_M5, iTime(_Symbol, PERIOD_D1, 0), TimeCurrent(), r);
   double pv = 0, v = 0;
   for(int i = 0; i < n; i++)
     {
      double typical = (r[i].high + r[i].low + r[i].close) / 3;
      pv += typical * (double)r[i].tick_volume;
      v += (double)r[i].tick_volume;
     }
   return(v > 0 ? pv / v : 0);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);
   PrintFormat("VWAP %.2f, price %.2f", DayVwap(), SymbolInfoDouble(_Symbol, SYMBOL_BID));
  }
