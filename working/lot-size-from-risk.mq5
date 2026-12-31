// Lot size from a risk in percent. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/lot-size-from-risk
input double RiskPercent = 1.0;    // of the balance
input int    StopPoints  = 1000;   // how far the stop is away

double LotsForRisk(const double risk, const double open, const double stop)
  {
   double loss = 0;                                       // what one lot loses, in your money
   if(!OrderCalcProfit(ORDER_TYPE_BUY, _Symbol, 1.0, open, stop, loss) || loss >= 0)
      return(0);
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   double lots = MathFloor(risk / -loss / step) * step;   // down, never up
   if(lots < SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN))
      return(0);                                          // the smallest lot would risk more than you want
   return(MathMin(lots, SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX)));
  }

void OnTick()
  {
   static datetime day = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == day)
      return;
   day = iTime(_Symbol, PERIOD_D1, 0);

   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double risk = AccountInfoDouble(ACCOUNT_BALANCE) * RiskPercent / 100.0;
   double lots = LotsForRisk(risk, ask, ask - StopPoints * _Point);
   PrintFormat("Risk %.2f, stop %.2f away: %.2f lots", risk, StopPoints * _Point, lots);
  }
