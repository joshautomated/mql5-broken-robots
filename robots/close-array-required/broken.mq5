//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'Close'
//| MetaEditor says: error 241: '[' - array required
//| MetaEditor says: error 256: undeclared identifier 'Open'
//| https://joshautomated.com/mql5-errors/close-array-required
//+------------------------------------------------------------------+
void OnTick()
  {
   if(Close[1] > Open[1])
      Print("The last candle was green");
  }
