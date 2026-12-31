// Heikin Ashi candles inside your robot. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/heikin-ashi
int HeikinAshi(double &open, double &close)      // 1 up, -1 down
  {
   MqlRates r[];
   int n = CopyRates(_Symbol, _Period, 1, 200, r);
   if(n < 50)
      return(0);
   open = r[0].open;
   close = r[0].close;
   for(int i = 1; i < n; i++)
     {
      open = (open + close) / 2;
      close = (r[i].open + r[i].high + r[i].low + r[i].close) / 4;
     }
   return(close > open ? 1 : -1);
  }

void OnTick()
  {
   static datetime last = 0;
   static int was = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double o = 0, c = 0;
   int now = HeikinAshi(o, c);
   if(now != 0 && now != was)
      PrintFormat("Turned %s: open %.2f, close %.2f", now > 0 ? "up" : "down", o, c);
   was = now;
  }
