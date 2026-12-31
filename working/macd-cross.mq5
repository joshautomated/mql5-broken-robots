// MACD line crosses its signal line. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/macd-cross
int macd = INVALID_HANDLE;

int OnInit()
  {
   macd = iMACD(_Symbol, _Period, 12, 26, 9, PRICE_CLOSE);
   return(macd == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   double line[], signal[];
   if(CopyBuffer(macd, 0, 1, 2, line) != 2 || CopyBuffer(macd, 1, 1, 2, signal) != 2)
      return;
   double before = line[0] - signal[0], now = line[1] - signal[1];   // the histogram
   if(before <= 0 && now > 0)
      PrintFormat("MACD crossed up, histogram %.2f", now);
   if(before >= 0 && now < 0)
      PrintFormat("MACD crossed down, histogram %.2f", now);
  }
