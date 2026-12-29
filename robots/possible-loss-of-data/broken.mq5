//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: warning 43: possible loss of data due to type conversion from 'double' to 'int'
//| https://joshautomated.com/mql5-errors/possible-loss-of-data
//+------------------------------------------------------------------+
void OnTick()
  {
   int thousands = AccountInfoDouble(ACCOUNT_BALANCE) / 1000;
   Print(thousands);
  }
