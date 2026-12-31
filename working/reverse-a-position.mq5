// Turn a position round. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/reverse-a-position
#include <Trade/Trade.mqh>
CTrade trade;

bool Reverse(const ulong ticket)
  {
   if(!PositionSelectByTicket(ticket))
      return(false);
   bool buy = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY;
   double lots = PositionGetDouble(POSITION_VOLUME);
   if(!trade.PositionClose(ticket) || trade.ResultRetcode() != TRADE_RETCODE_DONE)
      return(false);                                   // still open: do not add the other side
   return(buy ? trade.Sell(lots) : trade.Buy(lots));
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   if(PositionsTotal() == 0)
     {
      trade.Buy(0.10);                                 // something to turn round
      return;
     }
   if(Reverse(PositionGetTicket(0)) && PositionsTotal() == 1 && PositionGetTicket(0) > 0)
      PrintFormat("Turned round: a %s of %.2f lots now", PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY ? "buy" : "sell", PositionGetDouble(POSITION_VOLUME));
  }
