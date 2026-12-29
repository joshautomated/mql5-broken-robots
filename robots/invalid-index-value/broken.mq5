//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 203: invalid index value
//| https://joshautomated.com/mql5-errors/invalid-index-value
//+------------------------------------------------------------------+
input int Candles = 20;

void OnTick()
  {
   double closes[Candles];
   closes[0] = iClose(_Symbol, _Period, 0);
   Print(closes[0]);
  }
