// Close only the buys, or only the sells. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-only-the-buys
#include <Trade/Trade.mqh>
CTrade trade;

int CloseSide(const ENUM_POSITION_TYPE side)
  {
   int n = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)                   // from the end
     {
      ulong ticket = PositionGetTicket(i);                          // selects it as well
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol || PositionGetInteger(POSITION_TYPE) != side)
         continue;
      if(trade.PositionClose(ticket))
         n++;
     }
   return(n);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   trade.Buy(0.10);                                                 // something to work on
   trade.Buy(0.10);
   trade.Sell(0.10);
   int closed = CloseSide(POSITION_TYPE_BUY);
   PrintFormat("Buys closed: %d, positions left: %d", closed, PositionsTotal());
   CloseSide(POSITION_TYPE_SELL);
  }
