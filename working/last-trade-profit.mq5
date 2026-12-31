// Was the last trade a win, and how many losses in a row. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/last-trade-profit
#include <Trade/Trade.mqh>
CTrade trade;

int LossesInARow(double &newest)
  {
   int n = 0;
   newest = 0;
   if(!HistorySelect(0, TimeCurrent() + 60))
      return(0);
   bool seen = false;
   for(int i = HistoryDealsTotal() - 1; i >= 0; i--)
     {
      ulong deal = HistoryDealGetTicket(i);
      if(HistoryDealGetString(deal, DEAL_SYMBOL) != _Symbol || HistoryDealGetInteger(deal, DEAL_ENTRY) != DEAL_ENTRY_OUT)
         continue;
      double p = HistoryDealGetDouble(deal, DEAL_PROFIT) + HistoryDealGetDouble(deal, DEAL_SWAP) + HistoryDealGetDouble(deal, DEAL_COMMISSION);
      if(!seen)
        {
         newest = p;
         seen = true;
        }
      if(p >= 0)
         break;
      n++;
     }
   return(n);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);

   if(PositionsTotal() == 0)
     {
      trade.Buy(0.10);                              // something to look at
      return;
     }
   trade.PositionClose(PositionGetTicket(0));
   double p = 0;
   int n = LossesInARow(p);
   PrintFormat("Last trade %+.2f, losses in a row: %d", p, n);
  }
