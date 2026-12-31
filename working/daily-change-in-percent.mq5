// Change since yesterday in percent. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/daily-change-in-percent
double DailyChange()
  {
   double close = iClose(_Symbol, PERIOD_D1, 1);
   if(close <= 0)
      return(0);
   return((SymbolInfoDouble(_Symbol, SYMBOL_BID) / close - 1) * 100);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);
   PrintFormat("%+.2f%% since yesterday", DailyChange());
  }
