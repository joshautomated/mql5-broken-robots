// Stop everything when the equity falls too far. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/equity-stop
#include <Trade/Trade.mqh>
input double MaxFallPercent = 4;
CTrade trade;
double top = 0;
bool   stopped = false;

void Watch()
  {
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   top = MathMax(top, equity);
   double fall = 100 * (top - equity) / top;
   if(stopped || fall < MaxFallPercent)
      return;
   stopped = true;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      trade.PositionClose(PositionGetTicket(i));
   PrintFormat("Equity %.2f is %.1f%% below its top of %.2f: all closed, no new trades", equity, fall, top);
  }

void OnTick()
  {
   Watch();
   if(!stopped && !PositionSelect(_Symbol))
      trade.Buy(0.50);                                              // far too much, on purpose
  }
