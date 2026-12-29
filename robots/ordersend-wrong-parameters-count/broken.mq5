//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 199: wrong parameters count
//| https://joshautomated.com/mql5-errors/ordersend-wrong-parameters-count
//+------------------------------------------------------------------+
void OnTick()
  {
   double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   int ticket = OrderSend(_Symbol, ORDER_TYPE_BUY, 0.10, price, 3, 0, 0, "my robot");
  }
