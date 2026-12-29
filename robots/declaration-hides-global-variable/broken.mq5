//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: warning 62: declaration of 'period' hides global variable
//| https://joshautomated.com/mql5-errors/declaration-hides-global-variable
//+------------------------------------------------------------------+
int period = 14;

void OnTick()
  {
   int period = 50;
   Print("Working with ", period);
  }
