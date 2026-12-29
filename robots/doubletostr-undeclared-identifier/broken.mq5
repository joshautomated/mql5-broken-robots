//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'DoubleToStr'
//| MetaEditor says: error 149: ',' - unexpected token
//| MetaEditor says: error 152: 'price' - some operator expected
//| https://joshautomated.com/mql5-errors/doubletostr-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Comment("Price " + DoubleToStr(price, _Digits) + " at " + TimeToStr(TimeCurrent()));
  }
