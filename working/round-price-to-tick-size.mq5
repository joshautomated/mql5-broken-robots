// Round a price so the broker takes it. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/round-price-to-tick-size
double ValidPrice(const double price)
  {
   double tick = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   if(tick <= 0)
      return(NormalizeDouble(price, _Digits));
   return(NormalizeDouble(MathRound(price / tick) * tick, _Digits));
  }

int OnInit()
  {
   PrintFormat("Tick size %.2f, one point %.2f", SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE), _Point);
   PrintFormat("3612.3478 becomes %.2f", ValidPrice(3612.3478));
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
