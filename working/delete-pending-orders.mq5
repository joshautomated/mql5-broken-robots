// Delete all pending orders of your robot. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/delete-pending-orders
#include <Trade/Trade.mqh>
input ulong Magic = 2027;
CTrade trade;

int DeletePending(const ulong magic)
  {
   int n = 0;
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      ulong ticket = OrderGetTicket(i);                // selects it as well
      if(ticket == 0 || OrderGetString(ORDER_SYMBOL) != _Symbol || OrderGetInteger(ORDER_MAGIC) != (long)magic)
         continue;
      if(trade.OrderDelete(ticket))
         n++;
     }
   return(n);
  }

void OnTick()
  {
   static int step = 0;
   step++;
   if(step == 1)
     {
      trade.SetExpertMagicNumber(Magic);
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      trade.BuyStop(0.10, NormalizeDouble(ask + 3000 * _Point, _Digits));
      trade.BuyLimit(0.10, NormalizeDouble(ask - 3000 * _Point, _Digits));
     }
   if(step == 10)
     {
      int before = OrdersTotal(), n = DeletePending(Magic);
      PrintFormat("%d were waiting, %d deleted, %d left", before, n, OrdersTotal());
     }
  }
