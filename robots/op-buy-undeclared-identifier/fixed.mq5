//+------------------------------------------------------------------+
//| The same robot, mended.
//| OP_BUY and OP_SELL are MetaTrader 4 words. In MetaTrader 5 they
//| are ORDER_TYPE_BUY and ORDER_TYPE_SELL.
//| https://joshautomated.com/mql5-errors/op-buy-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   ENUM_ORDER_TYPE direction = ORDER_TYPE_BUY;
   if(direction == ORDER_TYPE_BUY)
      Print("Buy signal");
  }
