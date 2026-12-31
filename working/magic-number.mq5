// Tell your robot's trades from all others. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/magic-number
#include <Trade/Trade.mqh>
input ulong Magic = 2027;
CTrade trade;

int Mine()
  {
   int n = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      if(PositionGetTicket(i) > 0 && PositionGetString(POSITION_SYMBOL) == _Symbol && PositionGetInteger(POSITION_MAGIC) == (long)Magic)
         n++;
   return(n);
  }

void OnTick()
  {
   static int step = 0;
   if(++step != 1)
      return;
   trade.SetExpertMagicNumber(Magic);
   trade.Buy(0.10);
   trade.Buy(0.10);
   trade.SetExpertMagicNumber(4711);                                // somebody else's robot
   trade.Sell(0.10);
   trade.SetExpertMagicNumber(Magic);
   PrintFormat("%d positions on the account, %d of them are mine", PositionsTotal(), Mine());
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      if(PositionGetTicket(i) > 0)
         PrintFormat("Ticket %d has the number %d", (int)PositionGetInteger(POSITION_TICKET), (int)PositionGetInteger(POSITION_MAGIC));
  }
