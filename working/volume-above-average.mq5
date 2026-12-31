// Find candles with unusual volume. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/volume-above-average
input int    Candles = 20;
input double Times   = 2.0;

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double sum = 0;
   for(int i = 2; i < Candles + 2; i++)
      sum += (double)iVolume(_Symbol, _Period, i);
   double average = sum / Candles, now = (double)iVolume(_Symbol, _Period, 1);
   if(average > 0 && now >= Times * average)
      PrintFormat("The %s candle: %.0f ticks, %.1f times the usual", TimeToString(iTime(_Symbol, _Period, 1), TIME_MINUTES), now, now / average);
  }
