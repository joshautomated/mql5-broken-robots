//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: failed market buy 0.1 XAUUSD [Unsupported filling mode]
//| MetaTrader says: Not opened, code 10030
//| https://joshautomated.com/mql5-errors/unsupported-filling-mode
//+------------------------------------------------------------------+
void OnTick()
  {
   static bool sent = false;
   if(sent)
      return;
   sent = true;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   MqlTradeRequest request = {};
   MqlTradeResult  result  = {};
   request.action = TRADE_ACTION_DEAL;
   request.symbol = _Symbol;
   request.volume = 0.10;
   request.type   = ORDER_TYPE_BUY;
   request.price  = ask;
   request.type_filling = ORDER_FILLING_BOC;
   if(!OrderSend(request, result))
      Print("Not opened, code ", result.retcode);
  }
