//+------------------------------------------------------------------+
//| The same robot, mended.
//| Put the call into an if, and print the code when it fails.
//| https://joshautomated.com/mql5-errors/return-value-should-be-checked
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() > 0)
      return;
   MqlTradeRequest request = {};
   MqlTradeResult  result  = {};
   request.action = TRADE_ACTION_DEAL;
   request.symbol = _Symbol;
   request.volume = 0.10;
   request.type   = ORDER_TYPE_BUY;
   request.price  = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   if(!OrderSend(request, result))
      Print("Not opened, code ", result.retcode, ": ", result.comment);
  }
