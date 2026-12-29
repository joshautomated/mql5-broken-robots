//+------------------------------------------------------------------+
//| The same robot, mended.
//| CopyBuffer was asked for a value that is not there: too far
//| back, or too early. Check what comes back before you use it.
//| https://joshautomated.com/mql5-errors/requested-data-not-found-4806
//+------------------------------------------------------------------+
int handle;

int OnInit()
  {
   handle = iMA(_Symbol, _Period, 20, 0, MODE_SMA, PRICE_CLOSE);
   return(handle == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   double average[1];
   if(BarsCalculated(handle) < 20)
      return;                                   // not ready yet: try again on the next tick
   if(CopyBuffer(handle, 0, 1, 1, average) < 1)
      return;
  }
