// Do two markets move together. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/correlation-of-two-markets
input string Other   = "EURUSD";
input int    Candles = 100;

double Correlation(const string a, const string b, const int n)
  {
   double x[], y[], sx = 0, sy = 0, sxx = 0, syy = 0, sxy = 0;
   if(CopyClose(a, PERIOD_H1, 1, n + 1, x) != n + 1 || CopyClose(b, PERIOD_H1, 1, n + 1, y) != n + 1)
      return(EMPTY_VALUE);
   for(int i = 1; i <= n; i++)
     {
      double u = x[i] / x[i - 1] - 1, v = y[i] / y[i - 1] - 1;      // the change of one candle
      sx += u;
      sy += v;
      sxx += u * u;
      syy += v * v;
      sxy += u * v;
     }
   double under = (n * sxx - sx * sx) * (n * syy - sy * sy);
   return(under > 0 ? (n * sxy - sx * sy) / MathSqrt(under) : 0);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   double c = Correlation(_Symbol, Other, Candles);
   if(c != EMPTY_VALUE)
      PrintFormat("%s and %s, last %d hours: %+.2f", _Symbol, Other, Candles, c);
  }
