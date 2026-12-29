//+------------------------------------------------------------------+
//| The same robot, mended.
//| The trade was already closed, by its stop, by you or by the
//| robot itself a moment ago.
//| https://joshautomated.com/mql5-errors/position-doesnt-exist-10036
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

bool CloseTrade(ulong ticket)
  {
   if(!PositionSelectByTicket(ticket))   // gone already: nothing to close
      return(true);
   MqlTradeRequest request = {};
   MqlTradeResult  result = {};
   request.action       = TRADE_ACTION_DEAL;
   request.position     = ticket;
   request.symbol       = _Symbol;
   request.volume       = 0.10;
   request.type         = ORDER_TYPE_SELL;
   request.price        = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   request.type_filling = ORDER_FILLING_IOC;
   return(OrderSend(request, result));
  }

void OnTick()
  {
   static ulong ticket = 0;
   static int   step = 0;
   if(step == 0 && trade.Buy(0.10))
     {
      ticket = trade.ResultOrder();
      step = 1;
     }
   else if(step == 1)
     {
      CloseTrade(ticket);
      CloseTrade(ticket);
      step = 2;
     }
  }
