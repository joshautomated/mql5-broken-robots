//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'Ask'
//| MetaEditor says: error 256: undeclared identifier 'Bid'
//| https://joshautomated.com/mql5-errors
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = Ask;
   if(Bid > 0)
      Print("Price now: ", price);
  }
