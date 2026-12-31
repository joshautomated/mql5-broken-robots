// Highest high and lowest low of the last N candles. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/highest-high-lowest-low
input int Candles = 20;   // how many closed candles

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;                                                    // once for every candle
   last = iTime(_Symbol, _Period, 0);

   int hi = iHighest(_Symbol, _Period, MODE_HIGH, Candles, 1);   // a candle's number, not a price
   int lo = iLowest(_Symbol, _Period, MODE_LOW, Candles, 1);
   if(hi < 0 || lo < 0)
      return;                                                    // no history yet

   double top = iHigh(_Symbol, _Period, hi);
   double bottom = iLow(_Symbol, _Period, lo);
   PrintFormat("Highest %.2f, candle %d. Lowest %.2f, candle %d.", top, hi, bottom, lo);
  }
