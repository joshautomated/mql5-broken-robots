// Find a pin bar or hammer. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/pin-bar
int PinBar()             // 1 hammer, -1 shooting star, 0 none
  {
   double o = iOpen(_Symbol, _Period, 1), c = iClose(_Symbol, _Period, 1);
   double h = iHigh(_Symbol, _Period, 1), l = iLow(_Symbol, _Period, 1);
   double body = MathMax(MathAbs(c - o), _Point);
   double upper = h - MathMax(o, c), lower = MathMin(o, c) - l;
   if(lower >= 2 * body && upper <= body / 2)
      return(1);
   if(upper >= 2 * body && lower <= body / 2)
      return(-1);
   return(0);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   int p = PinBar();
   if(p != 0)
      PrintFormat("%s, closed at %.2f", p > 0 ? "Hammer" : "Shooting star", iClose(_Symbol, _Period, 1));
  }
