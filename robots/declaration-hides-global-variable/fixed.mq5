//+------------------------------------------------------------------+
//| The same robot, mended.
//| Two variables have the same name. Inside the function the outer
//| one is invisible. Rename one of them.
//| https://joshautomated.com/mql5-errors/declaration-hides-global-variable
//+------------------------------------------------------------------+
int period = 14;

void OnTick()
  {
   int slowPeriod = 50;
   Print("Working with ", period, " and ", slowPeriod);
  }
