// Two orders, one cancels the other. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/one-order-cancels-the-other
#include <Trade/Trade.mqh>
input double Away = 6;                                              // dollars from the price
CTrade trade;

int DeletePending()
  {
   int n = 0;
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      ulong ticket = OrderGetTicket(i);
      if(ticket > 0 && OrderGetString(ORDER_SYMBOL) == _Symbol && trade.OrderDelete(ticket))
         n++;
     }
   return(n);
  }

void OnTradeTransaction(const MqlTradeTransaction &t, const MqlTradeRequest &request, const MqlTradeResult &result)
  {
   if(t.type == TRADE_TRANSACTION_DEAL_ADD && PositionSelect(_Symbol) && OrdersTotal() > 0)
     {
      string side = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY ? "buy" : "sell";
      int gone = DeletePending();
      PrintFormat("The %s was filled, %d order deleted", side, gone);
     }
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   if(PositionSelect(_Symbol))
      trade.PositionClose(_Symbol);
   DeletePending();
   double up = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_ASK) + Away, _Digits), down = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_BID) - Away, _Digits);
   trade.BuyStop(0.10, up, _Symbol, down, 0);
   trade.SellStop(0.10, down, _Symbol, up, 0);
  }
