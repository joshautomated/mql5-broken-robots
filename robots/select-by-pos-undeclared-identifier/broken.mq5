//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'SELECT_BY_POS'
//| MetaEditor says: error 256: undeclared identifier 'MODE_TRADES'
//| MetaEditor says: error 199: wrong parameters count
//| https://joshautomated.com/mql5-errors/select-by-pos-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   for(int i = OrdersTotal() - 1; i >= 0; i--)
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
         Print("Open trade, profit ", OrderProfit());
  }
