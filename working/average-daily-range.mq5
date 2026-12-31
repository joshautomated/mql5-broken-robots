// Average daily range, and how much of it is used. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/average-daily-range
input int Days = 14;

double AverageRange()
  {
   MqlRates d[];
   int n = CopyRates(_Symbol, PERIOD_D1, 1, Days, d);
   if(n <= 0)
      return(0);
   double sum = 0;
   for(int i = 0; i < n; i++)
      sum += d[i].high - d[i].low;
   return(sum / n);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);

   double average = AverageRange();
   double today = iHigh(_Symbol, PERIOD_D1, 0) - iLow(_Symbol, PERIOD_D1, 0);
   if(average > 0)
      PrintFormat("Average %.2f, today %.2f so far: %.0f%% of it", average, today, today / average * 100);
  }
