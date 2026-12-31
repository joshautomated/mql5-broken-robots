// One robot for several markets. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/one-robot-several-markets
input string Markets = "XAUUSD,EURUSD";
string name[];
datetime seen[];

int OnInit()
  {
   int n = StringSplit(Markets, ',', name);
   ArrayResize(seen, n);
   ArrayInitialize(seen, 0);
   for(int i = 0; i < n; i++)
      if(!SymbolSelect(name[i], true))
         return(INIT_FAILED);                                       // your broker calls it something else
   EventSetTimer(10);
   return(INIT_SUCCEEDED);
  }

void OnTimer()
  {
   for(int i = 0; i < ArraySize(name); i++)
     {
      datetime t = iTime(name[i], PERIOD_D1, 0);
      if(t == 0 || t == seen[i])
         continue;                                                  // no data yet, or this day was done
      seen[i] = t;
      double before = iClose(name[i], PERIOD_D1, 1), close2 = iClose(name[i], PERIOD_D1, 2);
      int digits = (int)SymbolInfoInteger(name[i], SYMBOL_DIGITS);
      if(before > 0 && close2 > 0)
         PrintFormat("%s closed at %s, %+.2f%%", name[i], DoubleToString(before, digits), 100 * (before / close2 - 1));
     }
  }

void OnTick()
  {
  }

void OnDeinit(const int reason)
  {
   EventKillTimer();
  }
