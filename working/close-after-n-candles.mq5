// Close a trade after a number of candles. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-after-n-candles
#include <Trade/Trade.mqh>
input int Candles = 12;
CTrade trade;

void OnTick()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      datetime opened = (datetime)PositionGetInteger(POSITION_TIME);
      int age = iBarShift(_Symbol, _Period, opened);
      if(age >= Candles && trade.PositionClose(ticket))
         PrintFormat("Opened %s, closed after %d candles", TimeToString(opened), age);
     }
   if(PositionsTotal() == 0)
      trade.Buy(0.10);                              // something to close
  }
