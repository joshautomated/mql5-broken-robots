// Count candles of the same color in a row. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/candles-in-a-row
int InARow()
  {
   int n = 0, side = 0;
   for(int i = 1; i < 100; i++)
     {
      double body = iClose(_Symbol, _Period, i) - iOpen(_Symbol, _Period, i);
      int s = body > 0 ? 1 : body < 0 ? -1 : 0;
      if(s == 0 || (side != 0 && s != side))
         break;
      side = s;
      n++;
     }
   return(n * side);                                                // +4 = four green ones, -3 = three red ones
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   int n = InARow();
   if(MathAbs(n) >= 5)
      PrintFormat("%d %s candles in a row, now at %.2f", MathAbs(n), n > 0 ? "green" : "red", iClose(_Symbol, _Period, 1));
  }
