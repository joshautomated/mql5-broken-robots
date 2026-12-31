// Close half of a position. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-half-a-position
#include <Trade/Trade.mqh>
CTrade trade;

bool CloseHalf(const ulong ticket)
  {
   if(!PositionSelectByTicket(ticket))
      return(false);
   double min = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   double all = PositionGetDouble(POSITION_VOLUME);
   double half = NormalizeDouble(MathFloor(all / 2 / step + 0.0000001) * step, 8);
   if(half < min || all - half < min)
      return(false);                               // too small to split
   return(trade.PositionClosePartial(ticket, half));
  }

void OnTick()
  {
   static int step = 0;
   if(step++ == 0)
     {
      trade.Buy(0.30);                             // something to split
      return;
     }
   if(step == 50 && PositionsTotal() > 0)
     {
      ulong ticket = PositionGetTicket(0);
      bool ok = CloseHalf(ticket);
      if(ok && PositionSelectByTicket(ticket))
         PrintFormat("Half is closed, %.2f lots stay open", PositionGetDouble(POSITION_VOLUME));
     }
  }
