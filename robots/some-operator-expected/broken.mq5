//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'doble'
//| MetaEditor says: error 256: undeclared identifier 'price'
//| MetaEditor says: error 152: 'price' - some operator expected
//| https://joshautomated.com/mql5-errors/some-operator-expected
//+------------------------------------------------------------------+
void OnTick()
  {
   doble price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Print(price);
  }
