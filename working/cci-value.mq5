// Read the CCI. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/cci-value
input int Candles = 20;
int cci = INVALID_HANDLE;

int OnInit()
  {
   cci = iCCI(_Symbol, _Period, Candles, PRICE_TYPICAL);
   return(cci == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double v[];
   if(CopyBuffer(cci, 0, 1, 2, v) != 2)
      return;
   if(v[0] <= 100 && v[1] > 100)
      PrintFormat("CCI crossed 100 upwards: %.0f after %.0f", v[1], v[0]);
   if(v[0] >= -100 && v[1] < -100)
      PrintFormat("CCI crossed -100 downwards: %.0f after %.0f", v[1], v[0]);
  }
