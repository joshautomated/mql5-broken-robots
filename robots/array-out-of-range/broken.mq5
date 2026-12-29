//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: array out of range in 'robot.mq5' (6,13)
//| https://joshautomated.com/mql5-errors/array-out-of-range
//+------------------------------------------------------------------+
void OnTick()
  {
   double price[];
   ArrayResize(price, 3);
   for(int i = 0; i <= 3; i++)
      price[i] = iClose(_Symbol, _Period, i);
  }
