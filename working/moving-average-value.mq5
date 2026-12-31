// Get the value of a moving average. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/moving-average-value
input int Length = 50;
int ma = INVALID_HANDLE;

int OnInit()
  {
   ma = iMA(_Symbol, _Period, Length, 0, MODE_EMA, PRICE_CLOSE);   // once, never on every tick
   return(ma == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnDeinit(const int reason)
  {
   IndicatorRelease(ma);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   double v[];
   if(CopyBuffer(ma, 0, 1, 1, v) != 1)                             // the last closed candle
      return;
   PrintFormat("The handle is %d, the average is %.2f", ma, v[0]);
  }
