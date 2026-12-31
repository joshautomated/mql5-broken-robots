// Size of a candle's body and wicks. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/candle-body-and-wicks
void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   MqlRates c[];
   if(CopyRates(_Symbol, _Period, 1, 1, c) != 1)    // the last closed candle
      return;

   double body = MathAbs(c[0].close - c[0].open) / _Point;
   double upper = (c[0].high - MathMax(c[0].open, c[0].close)) / _Point;
   double lower = (MathMin(c[0].open, c[0].close) - c[0].low) / _Point;
   string side = (c[0].close > c[0].open ? "up" : "down");
   PrintFormat("Body %.0f points %s, upper wick %.0f, lower wick %.0f", body, side, upper, lower);
  }
