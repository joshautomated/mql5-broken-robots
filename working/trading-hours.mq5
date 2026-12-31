// Trade only between two hours. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/trading-hours
input int StartHour = 22;
input int EndHour   = 6;      // smaller than the start: over midnight

bool IsTradingTime()
  {
   MqlDateTime t;
   TimeToStruct(TimeCurrent(), t);                  // the broker's clock
   if(StartHour < EndHour)
      return(t.hour >= StartHour && t.hour < EndHour);
   return(t.hour >= StartHour || t.hour < EndHour);
  }

void OnTick()
  {
   static int was = -1;
   int now = IsTradingTime() ? 1 : 0;
   if(now == was)
      return;                                       // nothing has changed
   was = now;
   Print(now == 1 ? "Open for trades" : "Resting");
  }
