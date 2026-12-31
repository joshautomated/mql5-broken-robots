// Close everything before the weekend. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-on-friday
#include <Trade/Trade.mqh>
input int FridayHour = 20;    // on the broker's clock
CTrade trade;

bool WeekendIsNear()
  {
   MqlDateTime t;
   TimeToStruct(TimeCurrent(), t);
   return(t.day_of_week == 5 && t.hour >= FridayHour);
  }

void OnTick()
  {
   if(WeekendIsNear())
     {
      for(int i = PositionsTotal() - 1; i >= 0; i--)
        {
         ulong ticket = PositionGetTicket(i);
         if(ticket > 0 && PositionGetString(POSITION_SYMBOL) == _Symbol && trade.PositionClose(ticket))
            Print("Closed before the weekend");
        }
      return;                                       // and nothing new
     }
   if(PositionsTotal() == 0)
      trade.Buy(0.10);                              // something to close
  }
