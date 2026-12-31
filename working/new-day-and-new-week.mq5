// Notice a new day or a new week. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/new-day-and-new-week
bool NewOne(const ENUM_TIMEFRAMES tf, datetime &seen)
  {
   datetime t = iTime(_Symbol, tf, 0);
   if(t == 0 || t == seen)
      return(false);
   bool first = seen == 0;
   seen = t;
   return(!first);                                                  // the first look is no change
  }

void OnTick()
  {
   static datetime day = 0, week = 0;
   if(NewOne(PERIOD_W1, week))
      PrintFormat("A new week, first price %.2f", SymbolInfoDouble(_Symbol, SYMBOL_BID));
   if(NewOne(PERIOD_D1, day))
      PrintFormat("A new day, yesterday closed at %.2f", iClose(_Symbol, PERIOD_D1, 1));
  }
