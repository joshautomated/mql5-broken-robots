//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: warning 83: return value of 'OrderSend' should be checked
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
   OrderSend(request, result);
  }
