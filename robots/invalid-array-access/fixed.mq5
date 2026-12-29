//+------------------------------------------------------------------+
//| The same robot, mended.
//| The array has two dimensions and got only one number. Give it
//| both.
//| https://joshautomated.com/mql5-errors/invalid-array-access
//+------------------------------------------------------------------+
void OnTick()
  {
   double levels[3][2];
   levels[0][0] = 2600.0;
   levels[0][1] = 2650.0;
   Print(levels[0][0], " to ", levels[0][1]);
  }
