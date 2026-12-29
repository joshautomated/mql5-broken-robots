//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 228: name expected
//| MetaEditor says: error 125: variable already defined
//| MetaEditor says: error 282: identifier '_Period' already used
//| https://joshautomated.com/mql5-errors/name-expected
//+------------------------------------------------------------------+
bool Green()
  {
   return(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1));
  }

void OnTick()
  {
   Print("Hello");
  }
