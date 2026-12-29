//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: expert file SuperTrend.ex5 open error [2]
//| MetaTrader says: loading of SuperTrend XAUUSD,H1 failed [557]
//| MetaTrader says: cannot load custom indicator 'SuperTrend' (XAUUSD) [4802]
//| https://joshautomated.com/mql5-errors/cannot-load-custom-indicator
//+------------------------------------------------------------------+
int handle;

int OnInit()
  {
   handle = iCustom(_Symbol, _Period, "SuperTrend");
   if(handle == INVALID_HANDLE)
     {
      Print("No indicator, error ", GetLastError());
      return(INIT_FAILED);
     }
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
