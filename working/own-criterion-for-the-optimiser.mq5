// Give the optimiser your own goal. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/own-criterion-for-the-optimiser
#include <Trade/Trade.mqh>
input int MinTrades = 30;
CTrade trade;

double OnTester()
  {
   double profit = TesterStatistics(STAT_PROFIT), dip = TesterStatistics(STAT_EQUITY_DD), trades = TesterStatistics(STAT_TRADES);
   double goal = trades < MinTrades || dip <= 0 ? 0 : profit / dip;
   PrintFormat("%.0f trades, profit %.2f, deepest dip %.2f: the goal is %.2f", trades, profit, dip, goal);
   return(goal);                                                    // the optimiser looks for the largest
  }

void OnTick()
  {
   if(PositionSelect(_Symbol))
      return;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   trade.Buy(0.05, _Symbol, ask, NormalizeDouble(ask - 10, _Digits), NormalizeDouble(ask + 10, _Digits));
  }
