//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: No value, error 4806
//| https://joshautomated.com/mql5-errors/requested-data-not-found-4806
//+------------------------------------------------------------------+
int handle;

int OnInit()
  {
   handle = iMA(_Symbol, _Period, 20, 0, MODE_SMA, PRICE_CLOSE);
   int oldest = Bars(_Symbol, _Period);
   double average[1];
   if(CopyBuffer(handle, 0, oldest, 1, average) < 1)
      Print("No value, error ", GetLastError());
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
