//+------------------------------------------------------------------+
//| The same robot, mended.
//| The robot needs a second file, an indicator, and MetaTrader
//| cannot find it under that name.
//| https://joshautomated.com/mql5-errors/cannot-load-custom-indicator
//+------------------------------------------------------------------+
int handle;

int OnInit()
  {
   handle = iCustom(_Symbol, _Period, "Examples\\ZigZag");   // the folder below MQL5\Indicators, then the file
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
