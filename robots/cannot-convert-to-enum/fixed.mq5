//+------------------------------------------------------------------+
//| The same robot, mended.
//| In MetaTrader 5 a timeframe has a name, not a number of minutes:
//| PERIOD_H1.
//| https://joshautomated.com/mql5-errors/cannot-convert-to-enum
//+------------------------------------------------------------------+
void OnTick()
  {
   ENUM_TIMEFRAMES big = PERIOD_H1;
   Print(iClose(_Symbol, big, 1));
  }
