//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: Zero divide, check divider for zero to avoid this error in 'robot.ex5'
//| https://joshautomated.com/mql5-errors/zero-divide
//+------------------------------------------------------------------+
void OnTick()
  {
   int points = (int)((iHigh(_Symbol, _Period, 1) - iHigh(_Symbol, _Period, 1)) / _Point);
   int share = 1000 / points;
   Print(share);
  }
