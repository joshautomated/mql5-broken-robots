// Supertrend inside your robot. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/supertrend
input int    Length = 10;
input double Times  = 3.0;

int Supertrend(double &line)      // 1 up, -1 down, 0 not ready
  {
   MqlRates r[];
   int n = CopyRates(_Symbol, _Period, 1, 500, r);
   if(n < Length * 5)
      return(0);
   double atr = 0, up = 0, dn = 0;
   int dir = 1;
   for(int i = 1; i < n; i++)
     {
      double tr = MathMax(r[i].high, r[i - 1].close) - MathMin(r[i].low, r[i - 1].close);
      atr = (i == 1 ? tr : (atr * (Length - 1) + tr) / Length);           // Wilder's average, as on TradingView
      double mid = (r[i].high + r[i].low) / 2;
      double lower = mid - Times * atr, upper = mid + Times * atr;
      up = (i > 1 && r[i - 1].close > up ? MathMax(lower, up) : lower);   // only rises
      dn = (i > 1 && r[i - 1].close < dn ? MathMin(upper, dn) : upper);   // only falls
      if(dir == 1 && r[i].close < up)
         dir = -1;
      else
         if(dir == -1 && r[i].close > dn)
            dir = 1;
     }
   line = (dir == 1 ? up : dn);
   return(dir);
  }

void OnTick()
  {
   static datetime last = 0;
   static int was = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double line = 0;
   int now = Supertrend(line);
   if(now != 0 && now != was)
      PrintFormat("Supertrend is %s, line at %.2f", now > 0 ? "up" : "down", line);
   was = now;
  }
