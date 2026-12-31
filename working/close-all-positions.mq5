// Close all positions. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-all-positions
#include <Trade/Trade.mqh>
input ulong Magic = 2027;
CTrade trade;

int CloseAll(const ulong magic)
  {
   int closed = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)          // from the end
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol || PositionGetInteger(POSITION_MAGIC) != (long)magic)
         continue;
      if(trade.PositionClose(ticket) && trade.ResultRetcode() == TRADE_RETCODE_DONE)
         closed++;
      else
         PrintFormat("Ticket %I64u stays open: %s", ticket, trade.ResultRetcodeDescription());
     }
   return(closed);
  }

void OnTick()
  {
   static int step = 0;
   if(step++ == 0)
     {
      trade.SetExpertMagicNumber(Magic);
      for(int i = 0; i < 3; i++)
         trade.Buy(0.10);                                  // something to close
      return;
     }
   if(step == 50)
     {
      int n = CloseAll(Magic);
      PrintFormat("%d closed, %d left", n, PositionsTotal());
     }
  }
