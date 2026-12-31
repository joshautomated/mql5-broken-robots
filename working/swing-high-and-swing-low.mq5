// Swing high and swing low. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/swing-high-and-swing-low
input int Side = 3;      // candles on each side

bool IsSwingHigh(const int bar)
  {
   double h = iHigh(_Symbol, _Period, bar);
   for(int i = 1; i <= Side; i++)
      if(iHigh(_Symbol, _Period, bar + i) >= h || iHigh(_Symbol, _Period, bar - i) > h)
         return(false);
   return(true);
  }

bool IsSwingLow(const int bar)
  {
   double l = iLow(_Symbol, _Period, bar);
   for(int i = 1; i <= Side; i++)
      if(iLow(_Symbol, _Period, bar + i) <= l || iLow(_Symbol, _Period, bar - i) < l)
         return(false);
   return(true);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   int bar = Side + 1;                    // the newest candle with enough closed ones after it
   if(IsSwingHigh(bar))
      PrintFormat("Swing high %.2f, made at %s", iHigh(_Symbol, _Period, bar), TimeToString(iTime(_Symbol, _Period, bar)));
   if(IsSwingLow(bar))
      PrintFormat("Swing low %.2f, made at %s", iLow(_Symbol, _Period, bar), TimeToString(iTime(_Symbol, _Period, bar)));
  }
