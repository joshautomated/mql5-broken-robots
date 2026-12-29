//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'OP_BUY'
//| MetaEditor says: error 256: undeclared identifier 'OP_BUY'
//| https://joshautomated.com/mql5-errors/op-buy-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   int direction = OP_BUY;
   if(direction == OP_BUY)
      Print("Buy signal");
  }
