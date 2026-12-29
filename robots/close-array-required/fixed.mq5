//+------------------------------------------------------------------+
//| The same robot, mended.
//| Close[1] is now iClose(_Symbol, _Period, 1). The same goes for
//| Open, High, Low, Time and Volume.
//| https://joshautomated.com/mql5-errors/close-array-required
//+------------------------------------------------------------------+
void OnTick()
  {
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
      Print("The last candle was green");
  }
