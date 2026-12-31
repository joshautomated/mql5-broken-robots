// Trail the stop behind the last candles. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/trail-behind-the-last-candles
#include <Trade/Trade.mqh>
input int Candles = 3;
CTrade trade;

void Trail(const ulong ticket)
  {
   int at = iLowest(_Symbol, _Period, MODE_LOW, Candles, 1);        // from candle 1, the last closed one
   double stop = NormalizeDouble(iLow(_Symbol, _Period, at), _Digits), old = PositionGetDouble(POSITION_SL);
   double nearest = SymbolInfoDouble(_Symbol, SYMBOL_BID) - SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL) * _Point;
   if(stop > old && stop < nearest && trade.PositionModify(ticket, stop, PositionGetDouble(POSITION_TP)))
      PrintFormat("Stop from %.2f to %.2f", old, stop);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   if(PositionSelect(_Symbol))
      Trail(PositionGetInteger(POSITION_TICKET));
   else
     {
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      trade.Buy(0.10, _Symbol, ask, NormalizeDouble(ask - 30, _Digits), 0);
     }
  }
