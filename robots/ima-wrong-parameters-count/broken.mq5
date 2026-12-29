//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 199: wrong parameters count
//| https://joshautomated.com/mql5-errors/ima-wrong-parameters-count
//+------------------------------------------------------------------+
void OnTick()
  {
   double average = iMA(_Symbol, _Period, 20, 0, MODE_SMA, PRICE_CLOSE, 0);
   Print(average);
  }
