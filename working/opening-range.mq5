// High and low of the first hours of the day. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/opening-range
input int FromHour = 10;                                            // London on most brokers
input int ToHour   = 12;

bool Range(const datetime from, const datetime to, double &top, double &bottom)
  {
   double h[], l[];
   int n = CopyHigh(_Symbol, PERIOD_M15, from, to - 1, h);
   if(n <= 0 || CopyLow(_Symbol, PERIOD_M15, from, to - 1, l) != n)
      return(false);
   top = h[ArrayMaximum(h)];
   bottom = l[ArrayMinimum(l)];
   return(true);
  }

void OnTick()
  {
   static datetime done = 0;
   datetime day = iTime(_Symbol, PERIOD_D1, 0), to = day + ToHour * 3600;
   if(done == day || TimeCurrent() < to)
      return;                                                       // wait until the time is over
   done = day;
   double top, bottom;
   if(Range(day + FromHour * 3600, to, top, bottom))
      PrintFormat("%02d:00 to %02d:00: high %.2f, low %.2f, %.2f dollars wide", FromHour, ToHour, top, bottom, top - bottom);
  }
