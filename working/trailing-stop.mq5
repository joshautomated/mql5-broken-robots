// Trailing stop in points. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/trailing-stop
#include <Trade/Trade.mqh>
input int Trail = 1500;   // points behind the price
input int Step  = 300;    // move it only for this much
CTrade trade;

void TrailStops()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      double open = PositionGetDouble(POSITION_PRICE_OPEN), sl = PositionGetDouble(POSITION_SL), tp = PositionGetDouble(POSITION_TP);
      if(PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY)
        {
         double want = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_BID) - Trail * _Point, _Digits);
         if(want > open && want >= sl + Step * _Point && trade.PositionModify(ticket, want, tp))
            PrintFormat("Stop up to %.2f", want);
        }
      else
        {
         double want = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_ASK) + Trail * _Point, _Digits);
         if(want < open && (sl == 0 || want <= sl - Step * _Point) && trade.PositionModify(ticket, want, tp))
            PrintFormat("Stop down to %.2f", want);
        }
     }
  }

void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.Buy(0.10);               // something to follow
   TrailStops();
  }
