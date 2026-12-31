// Notice when the Bollinger Bands get narrow. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/bollinger-squeeze
input int Candles = 20;
input int Look    = 100;
int bands = INVALID_HANDLE;

int OnInit()
  {
   bands = iBands(_Symbol, _Period, Candles, 0, 2.0, PRICE_CLOSE);
   return(bands == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double mid[], up[], low[];
   if(CopyBuffer(bands, 0, 1, Look, mid) != Look || CopyBuffer(bands, 1, 1, Look, up) != Look || CopyBuffer(bands, 2, 1, Look, low) != Look)
      return;
   double width[];
   ArrayResize(width, Look);
   for(int i = 0; i < Look; i++)
      width[i] = 100 * (up[i] - low[i]) / mid[i];                   // in percent of the price
   if(ArrayMinimum(width) == Look - 1)                              // the newest one is the narrowest
      PrintFormat("Squeeze: the bands are %.2f%% wide, the narrowest of %d candles", width[Look - 1], Look);
  }
