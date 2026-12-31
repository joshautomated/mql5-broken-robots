// High, low and close of the day before. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/previous-day-high-low
void OnTick()
  {
   static datetime day = 0;
   datetime today = iTime(_Symbol, PERIOD_D1, 0);
   if(today == 0 || today == day)
      return;                                      // once a day
   day = today;

   double high = iHigh(_Symbol, PERIOD_D1, 1);
   double low = iLow(_Symbol, PERIOD_D1, 1);
   double close = iClose(_Symbol, PERIOD_D1, 1);
   PrintFormat("The day before: high %.2f, low %.2f, close %.2f", high, low, close);
  }
