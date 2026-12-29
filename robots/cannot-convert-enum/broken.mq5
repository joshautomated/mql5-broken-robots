//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 262: cannot convert enum
//| https://joshautomated.com/mql5-errors/cannot-convert-enum
//+------------------------------------------------------------------+
int OnInit()
  {
   int handle = iMA(_Symbol, _Period, 20, 0, PRICE_CLOSE, MODE_SMA);
   return(handle == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
