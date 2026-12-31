// Upper, middle and lower Bollinger band. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/bollinger-bands-values
int bands = INVALID_HANDLE;

int OnInit()
  {
   bands = iBands(_Symbol, _Period, 20, 0, 2.0, PRICE_CLOSE);
   return(bands == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   double mid[], up[], low[];
   if(CopyBuffer(bands, 0, 1, 1, mid) != 1 || CopyBuffer(bands, 1, 1, 1, up) != 1 || CopyBuffer(bands, 2, 1, 1, low) != 1)
      return;
   PrintFormat("Upper %.2f, middle %.2f, lower %.2f, width %.2f", up[0], mid[0], low[0], up[0] - low[0]);
  }
