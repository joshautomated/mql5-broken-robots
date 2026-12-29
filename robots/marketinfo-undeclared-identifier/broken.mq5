//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'MarketInfo'
//| MetaEditor says: error 149: ',' - unexpected token
//| MetaEditor says: error 152: '_Symbol' - some operator expected
//| https://joshautomated.com/mql5-errors/marketinfo-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   double spread = MarketInfo(_Symbol, MODE_SPREAD);
   double minimum = MarketInfo(_Symbol, MODE_MINLOT);
   Print(spread, " ", minimum);
  }
