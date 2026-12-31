// Count the open positions of your robot. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/count-open-positions
#include <Trade/Trade.mqh>
input ulong Magic = 2027;
CTrade trade;

int CountPositions(const ulong magic)
  {
   int n = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);       // selects it as well
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      if(PositionGetInteger(POSITION_MAGIC) == (long)magic)
         n++;
     }
   return(n);
  }

void OnTick()
  {
   static bool done = false;
   if(done)
      return;
   done = true;
   trade.SetExpertMagicNumber(Magic);
   trade.Buy(0.10);
   trade.Buy(0.10);
   trade.SetExpertMagicNumber(Magic + 1);        // as if another robot had bought
   trade.Buy(0.10);
   PrintFormat("%d open on the account, %d of them are ours", PositionsTotal(), CountPositions(Magic));
  }
