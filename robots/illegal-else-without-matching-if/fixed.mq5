//+------------------------------------------------------------------+
//| The same robot, mended.
//| More than one line belongs to the if, so they need curly
//| brackets around them.
//| https://joshautomated.com/mql5-errors/illegal-else-without-matching-if
//+------------------------------------------------------------------+
void OnTick()
  {
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
     {
      Print("Green");
      Print("Looking for a buy");
     }
   else
      Print("Red");
  }
