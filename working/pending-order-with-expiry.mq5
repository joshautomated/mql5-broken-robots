// Buy stop that runs out by itself. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/pending-order-with-expiry
#include <Trade/Trade.mqh>
input int Away  = 500;    // points above the ask
input int Stop  = 1000;
input int Hours = 6;      // how long it waits
CTrade trade;

void OnTick()
  {
   if(OrdersTotal() > 0 || PositionsTotal() > 0)
      return;
   static datetime day = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == day)
      return;                                      // one a day
   day = iTime(_Symbol, PERIOD_D1, 0);

   double price = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_ASK) + Away * _Point, _Digits);
   double sl = NormalizeDouble(price - Stop * _Point, _Digits);
   double tp = NormalizeDouble(price + 2 * Stop * _Point, _Digits);
   datetime until = TimeCurrent() + Hours * 3600;
   if(trade.BuyStop(0.10, price, _Symbol, sl, tp, ORDER_TIME_SPECIFIED, until))
      PrintFormat("Buy stop at %.2f, it waits until %s", price, TimeToString(until));
   else
      PrintFormat("Not taken: %d %s", trade.ResultRetcode(), trade.ResultRetcodeDescription());
  }
