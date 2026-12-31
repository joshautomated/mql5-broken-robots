// Only one trade a day. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/one-trade-per-day
#include <Trade/Trade.mqh>
input ulong Magic = 2027;
CTrade trade;

int OnInit()
  {
   trade.SetExpertMagicNumber(Magic);
   return(INIT_SUCCEEDED);
  }

int OpenedToday()
  {
   int n = 0;
   HistorySelect(iTime(_Symbol, PERIOD_D1, 0), TimeCurrent() + 60);
   for(int i = HistoryDealsTotal() - 1; i >= 0; i--)
     {
      ulong deal = HistoryDealGetTicket(i);
      if(HistoryDealGetString(deal, DEAL_SYMBOL) == _Symbol && HistoryDealGetInteger(deal, DEAL_MAGIC) == (long)Magic && HistoryDealGetInteger(deal, DEAL_ENTRY) == DEAL_ENTRY_IN)
         n++;
     }
   return(n);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   MqlDateTime t;
   TimeToStruct(TimeCurrent(), t);
   if(t.hour % 4 != 0 || PositionSelect(_Symbol))
      return;                                                       // wants to trade every four hours
   int n = OpenedToday();
   if(n > 0)
     {
      PrintFormat("No, trades today already: %d", n);
      return;
     }
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   if(trade.Buy(0.10, _Symbol, ask, NormalizeDouble(ask - 8, _Digits), NormalizeDouble(ask + 8, _Digits)))
      PrintFormat("Yes, the trade of the day at %.2f", ask);
  }
