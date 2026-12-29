//+------------------------------------------------------------------+
//| The same robot, mended.
//| A whole number was divided by zero. MetaTrader removes the robot
//| on the spot. Check the number before you divide.
//| https://joshautomated.com/mql5-errors/zero-divide
//+------------------------------------------------------------------+
void OnTick()
  {
   int points = (int)((iHigh(_Symbol, _Period, 1) - iLow(_Symbol, _Period, 1)) / _Point);
   if(points <= 0)
      return;
   int share = 1000 / points;
   if(share < 0)
      Print(share);
  }
