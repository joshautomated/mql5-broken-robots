//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 154: '}' - semicolon expected
//| MetaEditor says: error 154: '}' - semicolon expected
//| https://joshautomated.com/mql5-errors/semicolon-expected
//+------------------------------------------------------------------+
int Signal()
  {
   return(1)
  }

void OnTick()
  {
   Print(Signal());
  }
