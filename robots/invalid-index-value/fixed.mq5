//+------------------------------------------------------------------+
//| The same robot, mended.
//| The size in square brackets must be a fixed number. For a size
//| from an input, leave the brackets empty and use ArrayResize.
//| https://joshautomated.com/mql5-errors/invalid-index-value
//+------------------------------------------------------------------+
input int Candles = 20;

void OnTick()
  {
   double closes[];
   if(ArrayResize(closes, Candles) < 1)
      return;
   closes[0] = iClose(_Symbol, _Period, 0);
   Print(closes[0]);
  }
