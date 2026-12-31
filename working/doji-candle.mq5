// Recognise a doji. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/doji-candle
input double MaxBody = 8;                                           // the body in percent of the whole candle

bool Doji(const int i)
  {
   double range = iHigh(_Symbol, _Period, i) - iLow(_Symbol, _Period, i);
   if(range <= 0)
      return(false);
   return(100 * MathAbs(iClose(_Symbol, _Period, i) - iOpen(_Symbol, _Period, i)) / range <= MaxBody);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   if(!Doji(1))
      return;
   double body = MathAbs(iClose(_Symbol, _Period, 1) - iOpen(_Symbol, _Period, 1)), range = iHigh(_Symbol, _Period, 1) - iLow(_Symbol, _Period, 1);
   PrintFormat("Doji at %s: body %.2f, whole candle %.2f", TimeToString(iTime(_Symbol, _Period, 1), TIME_MINUTES), body, range);
  }
