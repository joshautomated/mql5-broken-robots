//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 152: 'Print' - some operator expected
//| MetaEditor says: error 145: '(' - unbalanced left parenthesis
//| MetaEditor says: warning 69: empty controlled statement found
//| https://joshautomated.com/mql5-errors/unbalanced-left-parenthesis
//+------------------------------------------------------------------+
void OnTick()
  {
   if((PositionsTotal() == 0 && AccountInfoDouble(ACCOUNT_EQUITY) > 1000)
      Print("Free to trade");
  }
