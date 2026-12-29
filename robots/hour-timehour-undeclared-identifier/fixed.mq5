//+------------------------------------------------------------------+
//| The same robot, mended.
//| Fill an MqlDateTime with TimeCurrent, then read now.hour,
//| now.min and now.day_of_week.
//| https://joshautomated.com/mql5-errors/hour-timehour-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   MqlDateTime now;
   TimeCurrent(now);
   if(now.hour >= 8 && now.hour < 20)
      Print("Inside my trading hours");
  }
