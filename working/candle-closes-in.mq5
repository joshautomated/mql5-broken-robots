// Seconds left until the candle closes. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/candle-closes-in
int SecondsLeft()
  {
   datetime end = iTime(_Symbol, _Period, 0) + PeriodSeconds(_Period);
   return((int)(end - TimeCurrent()));
  }

void OnTick()
  {
   int s = SecondsLeft();
   string left = StringFormat("The candle closes in %d:%02d", s / 60, s % 60);
   Comment(left);

   static int shown = 0;
   if(shown++ < 4)
      Print(left);
  }
