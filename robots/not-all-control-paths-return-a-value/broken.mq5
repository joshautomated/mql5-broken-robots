//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 117: '}' - not all control paths return a value
//| https://joshautomated.com/mql5-errors/not-all-control-paths-return-a-value
//+------------------------------------------------------------------+
int Signal()
  {
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
      return(1);
  }

void OnTick()
  {
   Print(Signal());
  }
