// Gap over the weekend. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/weekend-gap
void OnTick()
  {
   static datetime last = 0;
   datetime now = iTime(_Symbol, _Period, 0), before = iTime(_Symbol, _Period, 1);
   if(now == 0 || before == 0 || now == last)
      return;
   last = now;
   if(now - before < 86400)
      return;                                              // no pause of a day
   double gap = iOpen(_Symbol, _Period, 0) - iClose(_Symbol, _Period, 1);
   PrintFormat("After %d hours: gap of %+.2f, from %.2f to %.2f", (int)((now - before) / 3600), gap, iClose(_Symbol, _Period, 1), iOpen(_Symbol, _Period, 0));
  }
