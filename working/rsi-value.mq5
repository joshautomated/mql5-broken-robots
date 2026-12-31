// RSI value, and when it leaves 30 or 70. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/rsi-value
input int Length = 14;
int rsi = INVALID_HANDLE;

int OnInit()
  {
   rsi = iRSI(_Symbol, _Period, Length, PRICE_CLOSE);
   return(rsi == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   double v[];
   if(CopyBuffer(rsi, 0, 1, 2, v) != 2)
      return;
   if(v[0] < 30 && v[1] >= 30)
      PrintFormat("RSI is back above 30: %.1f, then %.1f", v[0], v[1]);
   if(v[0] > 70 && v[1] <= 70)
      PrintFormat("RSI is back below 70: %.1f, then %.1f", v[0], v[1]);
  }
