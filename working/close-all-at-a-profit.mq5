// Close everything at a profit in money. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-all-at-a-profit
#include <Trade/Trade.mqh>
input double Target = 50.0;     // in the currency of the account
CTrade trade;

double OpenProfit()
  {
   double sum = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      if(PositionGetTicket(i) > 0 && PositionGetString(POSITION_SYMBOL) == _Symbol)
         sum += PositionGetDouble(POSITION_PROFIT) + PositionGetDouble(POSITION_SWAP);
   return(sum);
  }

void OnTick()
  {
   if(PositionsTotal() == 0)
     {
      trade.Buy(0.10);                               // something to add up
      trade.Buy(0.10);
      return;
     }
   double now = OpenProfit();
   if(now < Target)
      return;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      trade.PositionClose(PositionGetTicket(i));
   PrintFormat("%+.2f reached, everything is closed", now);
  }
