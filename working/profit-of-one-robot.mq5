// Add up the profit of one robot. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/profit-of-one-robot
#include <Trade/Trade.mqh>
input ulong Magic = 2027;
CTrade trade;

double Closed(const ulong magic)
  {
   double sum = 0;
   HistorySelect(0, TimeCurrent() + 60);
   for(int i = HistoryDealsTotal() - 1; i >= 0; i--)
     {
      ulong deal = HistoryDealGetTicket(i);
      if(HistoryDealGetInteger(deal, DEAL_MAGIC) == (long)magic)    // openings too: the commission may be there
         sum += HistoryDealGetDouble(deal, DEAL_PROFIT) + HistoryDealGetDouble(deal, DEAL_SWAP) + HistoryDealGetDouble(deal, DEAL_COMMISSION);
     }
   return(sum);
  }

double Open(const ulong magic)
  {
   double sum = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      if(PositionGetTicket(i) > 0 && PositionGetInteger(POSITION_MAGIC) == (long)magic)
         sum += PositionGetDouble(POSITION_PROFIT) + PositionGetDouble(POSITION_SWAP);
   return(sum);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   PrintFormat("Closed %+.2f, open %+.2f", Closed(Magic), Open(Magic));
   trade.SetExpertMagicNumber(Magic);
   if(PositionSelect(_Symbol))
      trade.PositionClose(_Symbol);
   else
      trade.Buy(0.10);
  }
