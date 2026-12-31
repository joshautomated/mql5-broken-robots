// Detect a new candle. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/detect-new-candle
bool IsNewCandle()
  {
   static datetime last = 0;
   datetime now = iTime(_Symbol, _Period, 0);   // when the open candle began
   if(now == 0 || now == last)
      return(false);
   bool first = (last == 0);
   last = now;
   return(!first);                              // the candle you started in is not a new one
  }

void OnTick()
  {
   if(!IsNewCandle())
      return;
   PrintFormat("A candle has closed at %.2f", iClose(_Symbol, _Period, 1));
  }
