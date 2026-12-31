// Round the lot size so the broker takes it. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/round-lot-size
double ValidLots(double lots)
  {
   double min = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double max = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   lots = MathRound(lots / step) * step;          // MathFloor instead never goes above your risk
   lots = MathMax(min, MathMin(max, lots));
   return(NormalizeDouble(lots, 8));              // takes the crumbs of the division away
  }

int OnInit()
  {
   double tries[] = {0.123456, 0.001, 7.777, 99999.0};
   for(int i = 0; i < ArraySize(tries); i++)
      PrintFormat("%.6f becomes %.2f", tries[i], ValidLots(tries[i]));
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
