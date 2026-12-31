// Add to a winning position. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/add-to-a-winning-trade
#include <Trade/Trade.mqh>
input double Step     = 8;                                          // dollars between two parts
input int    MaxParts = 3;
CTrade trade;

int Parts(double &newest)
  {
   int n = 0;
   datetime young = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(PositionGetTicket(i) == 0 || PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      n++;
      datetime t = (datetime)PositionGetInteger(POSITION_TIME);
      if(t >= young)
        {
         young = t;
         newest = PositionGetDouble(POSITION_PRICE_OPEN);
        }
     }
   return(n);
  }

void OnTick()
  {
   double newest = 0, ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   int n = Parts(newest);
   if(n > 0 && (n >= MaxParts || ask < newest + Step))
      return;                                                       // full, or not far enough
   double stop = NormalizeDouble(ask - 20, _Digits);
   if(!trade.Buy(0.05, _Symbol, ask, stop, 0))
      return;
   PrintFormat("Part %d of %d at %.2f", n + 1, MaxParts, ask);
   for(int i = PositionsTotal() - 1; i >= 0; i--)                   // one stop for all of them
      if(PositionGetTicket(i) > 0 && PositionGetString(POSITION_SYMBOL) == _Symbol && PositionGetDouble(POSITION_SL) < stop)
         trade.PositionModify(PositionGetTicket(i), stop, 0);
  }
