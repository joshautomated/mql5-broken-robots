//+------------------------------------------------------------------+
//| The same robot, mended.
//| In MetaTrader 5 an indicator is created once and read with
//| CopyBuffer. The number does not come straight out of iMA.
//| https://joshautomated.com/mql5-errors/ima-wrong-parameters-count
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
   if(CopyBuffer(handle, 0, 0, 1, average) == 1)
      Print(average[0]);
  }
