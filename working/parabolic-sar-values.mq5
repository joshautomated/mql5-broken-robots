// Read the Parabolic SAR. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/parabolic-sar-values
int sar = INVALID_HANDLE;

int OnInit()
  {
   sar = iSAR(_Symbol, _Period, 0.02, 0.2);
   return(sar == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double dot[];
   if(CopyBuffer(sar, 0, 1, 2, dot) != 2)                           // dot[1] is the last closed candle, dot[0] the one before
      return;
   bool up = iClose(_Symbol, _Period, 1) > dot[1], before = iClose(_Symbol, _Period, 2) > dot[0];
   if(up != before)
      PrintFormat("The dots changed to %s the price, dot %.2f, close %.2f", up ? "below" : "above", dot[1], iClose(_Symbol, _Period, 1));
  }
