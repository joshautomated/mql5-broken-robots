// Pip size of any currency pair. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/pip-size
double PipSize(const string symbol)
  {
   int digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);
   double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   return(digits == 3 || digits == 5 ? point * 10 : point);
  }

int OnInit()
  {
   string pairs[] = {"EURUSD", "USDJPY", "GBPUSD"};
   for(int i = 0; i < ArraySize(pairs); i++)
      if(SymbolSelect(pairs[i], true))
         PrintFormat("%s: %d digits, one pip is %s", pairs[i], (int)SymbolInfoInteger(pairs[i], SYMBOL_DIGITS), DoubleToString(PipSize(pairs[i]), 4));
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
