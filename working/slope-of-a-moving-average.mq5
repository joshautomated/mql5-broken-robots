// Is the moving average rising or falling. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/slope-of-a-moving-average
input int Candles = 50;
input int Back    = 10;
int average = INVALID_HANDLE, atr = INVALID_HANDLE;

int OnInit()
  {
   average = iMA(_Symbol, _Period, Candles, 0, MODE_EMA, PRICE_CLOSE);
   atr = iATR(_Symbol, _Period, 14);
   return(average == INVALID_HANDLE || atr == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   double m[], a[1];
   if(CopyBuffer(average, 0, 1, Back + 1, m) != Back + 1 || CopyBuffer(atr, 0, 1, 1, a) != 1 || a[0] == 0)
      return;
   double slope = (m[Back] - m[0]) / a[0];                          // m[Back] is the newest value
   PrintFormat("%s: %+.2f times the ATR in %d candles", slope > 0.5 ? "rising" : slope < -0.5 ? "falling" : "flat", slope, Back);
  }
