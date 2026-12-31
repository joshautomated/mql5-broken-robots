// Close trades that are open too long. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-trades-after-n-hours
#include <Trade/Trade.mqh>
input int MaxHours = 6;
CTrade trade;

void CloseOld()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      long age = TimeCurrent() - (datetime)PositionGetInteger(POSITION_TIME);
      double profit = PositionGetDouble(POSITION_PROFIT);
      if(age >= MaxHours * 3600 && trade.PositionClose(ticket))
         PrintFormat("Closed after %.1f hours with %+.2f", age / 3600.0, profit);
     }
  }

void OnTick()
  {
   CloseOld();
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   trade.Buy(0.10);                                                 // something to work on
  }
