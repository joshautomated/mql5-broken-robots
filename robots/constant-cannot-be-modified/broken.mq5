//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 189: 'Lots' - constant cannot be modified
//| https://joshautomated.com/mql5-errors/constant-cannot-be-modified
//+------------------------------------------------------------------+
input double Lots = 0.10;

void OnTick()
  {
   if(AccountInfoDouble(ACCOUNT_BALANCE) > 5000)
      Lots = 0.20;
   Print(Lots);
  }
