// Close a trade when the signal turns. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/close-when-the-signal-turns
#include <Trade/Trade.mqh>
input int FastCandles = 8;
input int SlowCandles = 21;
CTrade trade;
int fast = INVALID_HANDLE, slow = INVALID_HANDLE;

int OnInit()
  {
   fast = iMA(_Symbol, _Period, FastCandles, 0, MODE_EMA, PRICE_CLOSE);
   slow = iMA(_Symbol, _Period, SlowCandles, 0, MODE_EMA, PRICE_CLOSE);
   return(fast == INVALID_HANDLE || slow == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

int Signal()
  {
   double f[1], s[1];
   if(CopyBuffer(fast, 0, 1, 1, f) != 1 || CopyBuffer(slow, 0, 1, 1, s) != 1)
      return(0);
   return(f[0] > s[0] ? 1 : -1);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   int signal = Signal();
   if(signal == 0)
      return;
   if(PositionSelect(_Symbol))
     {
      int side = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY ? 1 : -1;
      if(side == signal)
         return;                                                    // still right
      double profit = PositionGetDouble(POSITION_PROFIT);
      if(!trade.PositionClose(_Symbol))
         return;                                                    // try again with the next candle
      PrintFormat("The signal turned: %s closed with %+.2f", side > 0 ? "buy" : "sell", profit);
     }
   if(signal > 0)
      trade.Buy(0.10);
   else
      trade.Sell(0.10);
  }
