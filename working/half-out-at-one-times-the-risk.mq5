// Take half off at one times the risk. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/half-out-at-one-times-the-risk
#include <Trade/Trade.mqh>
input double StopDollars = 10;
CTrade trade;

void Manage()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      double entry = PositionGetDouble(POSITION_PRICE_OPEN), stop = PositionGetDouble(POSITION_SL), lots = PositionGetDouble(POSITION_VOLUME);
      if(stop >= entry)
         continue;                                                  // done already: the stop is at the entry
      double risk = entry - stop, now = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      if(now - entry < risk)
         continue;
      double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP), half = MathFloor(lots / 2 / step) * step;
      if(half >= SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN) && trade.PositionClosePartial(ticket, half) && trade.PositionModify(ticket, entry, 0))
         PrintFormat("Half out at %.2f, %.2f lots go on, stop at the entry %.2f", now, lots - half, entry);
     }
  }

void OnTick()
  {
   Manage();
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last || PositionsTotal() > 0)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   trade.Buy(0.20, _Symbol, ask, NormalizeDouble(ask - StopDollars, _Digits), 0);
  }
