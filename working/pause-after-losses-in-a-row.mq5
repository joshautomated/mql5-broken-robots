// Pause after several losses in a row. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/pause-after-losses-in-a-row
#include <Trade/Trade.mqh>
input int MaxLosses = 3;
CTrade trade;

int LossesInARow()
  {
   int n = 0;
   HistorySelect(0, TimeCurrent() + 60);
   for(int i = HistoryDealsTotal() - 1; i >= 0; i--)
     {
      ulong deal = HistoryDealGetTicket(i);
      if(HistoryDealGetInteger(deal, DEAL_ENTRY) != DEAL_ENTRY_OUT || HistoryDealGetString(deal, DEAL_SYMBOL) != _Symbol)
         continue;                                                  // only deals that closed something
      double money = HistoryDealGetDouble(deal, DEAL_PROFIT) + HistoryDealGetDouble(deal, DEAL_SWAP) + HistoryDealGetDouble(deal, DEAL_COMMISSION);
      if(money >= 0)
         break;
      n++;
     }
   return(n);
  }

void OnTick()
  {
   static datetime until = 0;
   if(TimeCurrent() < until || PositionSelect(_Symbol))
      return;
   int n = LossesInARow();
   if(n >= MaxLosses && until == 0)
     {
      until = TimeCurrent() + 86400;
      PrintFormat("%d losses in a row: pause until %s", n, TimeToString(until));
      return;
     }
   if(n == 0)
      until = 0;
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   trade.Sell(0.10, _Symbol, bid, NormalizeDouble(bid + 4, _Digits), NormalizeDouble(bid - 6, _Digits));
  }
