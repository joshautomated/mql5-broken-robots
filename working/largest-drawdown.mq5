// Largest drawdown of the account. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/largest-drawdown
#include <Trade/Trade.mqh>
CTrade trade;
double peak = 0, worst = 0;

void Watch()
  {
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   peak = MathMax(peak, equity);
   double fall = (peak > 0 ? (peak - equity) / peak * 100 : 0);
   if(fall >= worst + 0.5)                           // say it at every new half percent
     {
      worst = fall;
      PrintFormat("Drawdown %.2f%%, from %.2f down to %.2f", worst, peak, equity);
     }
  }

void OnTick()
  {
   Watch();
   if(PositionsTotal() == 0)
      trade.Buy(0.20);                               // something that moves the equity
  }
