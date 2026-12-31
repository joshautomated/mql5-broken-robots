// Find an engulfing candle. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/engulfing-candle
int Engulfing()          // 1 bullish, -1 bearish, 0 none
  {
   MqlRates r[];
   if(CopyRates(_Symbol, _Period, 1, 2, r) != 2)
      return(0);
   bool up0 = r[0].close > r[0].open, up1 = r[1].close > r[1].open;   // [0] is the older one
   if(!up0 && up1 && r[1].close >= r[0].open && r[1].open <= r[0].close)
      return(1);
   if(up0 && !up1 && r[1].close <= r[0].open && r[1].open >= r[0].close)
      return(-1);
   return(0);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   int e = Engulfing();
   if(e != 0)
      PrintFormat("%s engulfing, closed at %.2f", e > 0 ? "Bullish" : "Bearish", iClose(_Symbol, _Period, 1));
  }
