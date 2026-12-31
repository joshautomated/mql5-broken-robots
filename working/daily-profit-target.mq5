// Stop for the day when the goal is reached. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/daily-profit-target
#include <Trade/Trade.mqh>
input double GoalPercent = 0.5;
CTrade   trade;
double   start = 0;
datetime day = 0;
bool     done = false;

void OnTick()
  {
   datetime today = iTime(_Symbol, PERIOD_D1, 0);
   if(today != day)
     {
      day = today;                                                  // a new morning
      start = AccountInfoDouble(ACCOUNT_BALANCE);
      done = false;
     }
   if(done)
      return;
   double made = 100 * (AccountInfoDouble(ACCOUNT_EQUITY) / start - 1);
   if(made >= GoalPercent)
     {
      done = true;
      for(int i = PositionsTotal() - 1; i >= 0; i--)
         trade.PositionClose(PositionGetTicket(i));
      PrintFormat("%+.2f%% reached, enough for today", made);
      return;
     }
   if(!PositionSelect(_Symbol))
     {
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      trade.Buy(0.10, _Symbol, ask, NormalizeDouble(ask - 15, _Digits), 0);
     }
  }
