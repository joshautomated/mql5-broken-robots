//+------------------------------------------------------------------+
//| The same robot, mended.
//| The function promises a number and sometimes ends without one.
//| Add a return at the end.
//| https://joshautomated.com/mql5-errors/not-all-control-paths-return-a-value
//+------------------------------------------------------------------+
int Signal()
  {
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
      return(1);
   return(0);
  }

void OnTick()
  {
   Print(Signal());
  }
