// Find an inside bar. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/inside-bar
bool InsideBar()
  {
   double h1 = iHigh(_Symbol, _Period, 1), l1 = iLow(_Symbol, _Period, 1);   // the candle that has just closed
   double h2 = iHigh(_Symbol, _Period, 2), l2 = iLow(_Symbol, _Period, 2);   // the one before it, the mother
   return(h1 < h2 && l1 > l2);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   if(InsideBar())
      PrintFormat("Inside bar between %.2f and %.2f", iLow(_Symbol, _Period, 2), iHigh(_Symbol, _Period, 2));
  }
