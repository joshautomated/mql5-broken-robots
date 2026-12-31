// Stop trading after a daily loss. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/daily-loss-limit
#include <Trade/Trade.mqh>
input double LimitPercent = 1.0;
CTrade trade;
double start = 0;
bool resting = false;

void OnTick()
  {
   static datetime day = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) != day)          // a new day
     {
      day = iTime(_Symbol, PERIOD_D1, 0);
      start = AccountInfoDouble(ACCOUNT_EQUITY);
      resting = false;
     }
   if(resting)
      return;

   double lost = start - AccountInfoDouble(ACCOUNT_EQUITY);
   if(lost >= start * LimitPercent / 100.0)
     {
      for(int i = PositionsTotal() - 1; i >= 0; i--)
         trade.PositionClose(PositionGetTicket(i));
      resting = true;
      PrintFormat("%.2f lost, no more trades today", lost);
      return;
     }
   if(PositionsTotal() == 0)
      trade.Buy(0.10);                              // something that can lose
  }
