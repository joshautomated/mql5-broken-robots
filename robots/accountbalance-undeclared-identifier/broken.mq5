//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'AccountBalance'
//| MetaEditor says: error 157: ')' - expression expected
//| MetaEditor says: error 256: undeclared identifier 'AccountEquity'
//| https://joshautomated.com/mql5-errors/accountbalance-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   double risk = AccountBalance() * 0.01;
   Print("Risk: ", risk, " of ", AccountEquity());
  }
