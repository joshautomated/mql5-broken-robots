//+------------------------------------------------------------------+
//| The same robot, mended.
//| Your function has the name of something MetaTrader already
//| knows. Give it another name.
//| https://joshautomated.com/mql5-errors/name-expected
//+------------------------------------------------------------------+
bool LastCandleGreen()
  {
   return(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1));
  }

void OnTick()
  {
   Print(LastCandleGreen());
  }
