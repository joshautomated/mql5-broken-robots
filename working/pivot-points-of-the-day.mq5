// Work out the pivot points of the day. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/pivot-points-of-the-day
void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   double h = iHigh(_Symbol, PERIOD_D1, 1), l = iLow(_Symbol, PERIOD_D1, 1), c = iClose(_Symbol, PERIOD_D1, 1);   // yesterday
   double p = (h + l + c) / 3;
   PrintFormat("Pivot %.2f, above it %.2f and %.2f, below it %.2f and %.2f", p, 2 * p - l, p + h - l, 2 * p - h, p - h + l);
  }
