//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'Hour'
//| MetaEditor says: error 157: ')' - expression expected
//| MetaEditor says: error 256: undeclared identifier 'TimeHour'
//| https://joshautomated.com/mql5-errors/hour-timehour-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   if(Hour() >= 8 && TimeHour(TimeLocal()) < 20)
      Print("Inside my trading hours");
  }
