//+------------------------------------------------------------------+
//| The same robot, mended.
//| The robot asked for a place in a list that does not exist.
//| MetaTrader removes it from the chart at once.
//| https://joshautomated.com/mql5-errors/array-out-of-range
//+------------------------------------------------------------------+
void OnTick()
  {
   double price[];
   ArrayResize(price, 3);
   for(int i = 0; i < ArraySize(price); i++)
      price[i] = iClose(_Symbol, _Period, i);
  }
