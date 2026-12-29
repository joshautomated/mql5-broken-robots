//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: warning 94: implicit conversion from 'long' to 'string'
//| https://joshautomated.com/mql5-errors/implicit-conversion-number-to-string
//+------------------------------------------------------------------+
void OnTick()
  {
   string text = "Leverage 1:" + AccountInfoInteger(ACCOUNT_LEVERAGE);
   Comment(text);
  }
