// Average, largest, smallest and middle of a list. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/average-of-an-array
#include <Math/Stat/Math.mqh>

int OnInit()
  {
   double v[];
   ArrayResize(v, 6);                               // room first
   v[0] = 12; v[1] = 7; v[2] = 30; v[3] = 9; v[4] = 15; v[5] = 11;
   double top = v[ArrayMaximum(v)], low = v[ArrayMinimum(v)];
   PrintFormat("Largest %.1f, smallest %.1f", top, low);
   PrintFormat("Average %.1f, middle %.1f", MathMean(v), MathMedian(v));
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
