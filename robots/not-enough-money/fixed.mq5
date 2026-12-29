//+------------------------------------------------------------------+
//| The same robot, mended.
//| The trade was larger than the account can carry. Let the robot
//| work out the lot from the risk and the stop.
//| https://joshautomated.com/mql5-errors/not-enough-money
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

input double RiskPercent = 1.0;
input double StopDollars = 10.0;

void OnTick()
  {
   static bool sent = false;
   if(sent)
      return;
   sent = true;
   double ask  = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double lose = 0;
   if(!OrderCalcProfit(ORDER_TYPE_BUY, _Symbol, 1.0, ask, ask - StopDollars, lose) || lose == 0)
      return;
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   double lots = AccountInfoDouble(ACCOUNT_BALANCE) * RiskPercent / 100 / MathAbs(lose);
   lots = MathFloor(lots / step) * step;
   if(lots >= SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN))
      trade.Buy(lots, _Symbol, ask, ask - StopDollars);
  }
