//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 120: 'levels' - invalid array access
//| https://joshautomated.com/mql5-errors/invalid-array-access
//+------------------------------------------------------------------+
void OnTick()
  {
   double levels[3][2];
   levels[0][0] = 2600.0;
   levels[0][1] = 2650.0;
   Print(levels[0]);
  }
