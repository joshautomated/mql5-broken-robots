// ADX, +DI and -DI. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/adx-trend-strength
int adx = INVALID_HANDLE;

int OnInit()
  {
   adx = iADXWilder(_Symbol, _Period, 14);
   return(adx == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);

   double a[], up[], down[];
   if(CopyBuffer(adx, 0, 1, 1, a) != 1 || CopyBuffer(adx, 1, 1, 1, up) != 1 || CopyBuffer(adx, 2, 1, 1, down) != 1)
      return;
   PrintFormat("ADX %.1f, +DI %.1f, -DI %.1f: %s", a[0], up[0], down[0], a[0] < 25 ? "no trend" : up[0] > down[0] ? "up" : "down");
  }
