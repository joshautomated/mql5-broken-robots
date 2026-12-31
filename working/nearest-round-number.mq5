// Find the nearest round number. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/nearest-round-number
input double Step = 50;                                             // dollars on gold, 0.0100 on EURUSD

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double below = MathFloor(price / Step) * Step, above = MathCeil(price / Step) * Step, nearest = MathRound(price / Step) * Step;
   PrintFormat("Price %.2f lies between %.0f and %.0f, nearest %.0f, %.2f away", price, below, above, nearest, MathAbs(price - nearest));
  }
