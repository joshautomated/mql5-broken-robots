// Move the stop to break even. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/break-even
#include <Trade/Trade.mqh>
input int After = 1000;   // points of profit before it moves
input int Plus  = 50;     // points above the entry, for the costs
CTrade trade;

void BreakEven()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      bool buy = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY;
      double open = PositionGetDouble(POSITION_PRICE_OPEN), sl = PositionGetDouble(POSITION_SL);
      double now = PositionGetDouble(POSITION_PRICE_CURRENT);
      double gain = (buy ? now - open : open - now) / _Point;
      double want = NormalizeDouble(buy ? open + Plus * _Point : open - Plus * _Point, _Digits);
      if(gain < After || (buy ? sl >= want : sl > 0 && sl <= want))
         continue;                                          // too early, or done already
      if(trade.PositionModify(ticket, want, PositionGetDouble(POSITION_TP)))
         PrintFormat("Entry %.2f, price %.2f: the stop is at %.2f now", open, now, want);
     }
  }

void OnTick()
  {
   static bool first = true;
   if(first && trade.Buy(0.10))      // something to protect
      first = false;
   BreakEven();
  }
