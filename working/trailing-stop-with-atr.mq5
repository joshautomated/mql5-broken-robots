// Trail the stop with the ATR. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/trailing-stop-with-atr
#include <Trade/Trade.mqh>
input int    Candles = 14;
input double Times   = 2.5;
CTrade trade;
int    atr = INVALID_HANDLE;

int OnInit()
  {
   atr = iATR(_Symbol, _Period, Candles);
   return(atr == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double v[1];
   if(CopyBuffer(atr, 0, 1, 1, v) != 1)                             // the ATR of the last closed candle
      return;
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID), stop = NormalizeDouble(bid - Times * v[0], _Digits);
   if(!PositionSelect(_Symbol))
     {
      trade.Buy(0.10, _Symbol, 0, stop, 0);
      return;
     }
   double old = PositionGetDouble(POSITION_SL);
   if(stop > old && trade.PositionModify(_Symbol, stop, PositionGetDouble(POSITION_TP)))
      PrintFormat("ATR %.2f, stop from %.2f to %.2f", v[0], old, stop);
  }
