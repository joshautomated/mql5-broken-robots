//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 262: cannot convert 60 to enum 'ENUM_TIMEFRAMES'
//| https://joshautomated.com/mql5-errors/cannot-convert-to-enum
//+------------------------------------------------------------------+
void OnTick()
  {
   ENUM_TIMEFRAMES big = 60;
   Print(iClose(_Symbol, big, 1));
  }
