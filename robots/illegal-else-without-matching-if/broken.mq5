//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 183: illegal 'else' without matching 'if'
//| https://joshautomated.com/mql5-errors/illegal-else-without-matching-if
//+------------------------------------------------------------------+
void OnTick()
  {
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
      Print("Green");
      Print("Looking for a buy");
   else
      Print("Red");
  }
