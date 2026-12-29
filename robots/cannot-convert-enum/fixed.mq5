//+------------------------------------------------------------------+
//| The same robot, mended.
//| A setting stands in the wrong place. Compare the order with the
//| line MetaEditor shows below the error.
//| https://joshautomated.com/mql5-errors/cannot-convert-enum
//+------------------------------------------------------------------+
int OnInit()
  {
   int handle = iMA(_Symbol, _Period, 20, 0, MODE_SMA, PRICE_CLOSE);
   return(handle == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
