// Sort a list by one of its values. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/sort-a-list-of-structs
struct Day
  {
   datetime time;
   double   range;
  };

void SortByRange(Day &a[])
  {
   for(int i = 1; i < ArraySize(a); i++)
     {
      Day x = a[i];
      int k = i - 1;
      while(k >= 0 && a[k].range < x.range)                         // the largest first
        {
         a[k + 1] = a[k];
         k--;
        }
      a[k + 1] = x;
     }
  }

void OnTick()
  {
   static bool told = false;
   if(told || iBars(_Symbol, PERIOD_D1) < 40)
      return;
   told = true;
   Day d[30];
   for(int i = 0; i < 30; i++)
     {
      d[i].time = iTime(_Symbol, PERIOD_D1, i + 1);
      d[i].range = iHigh(_Symbol, PERIOD_D1, i + 1) - iLow(_Symbol, PERIOD_D1, i + 1);
     }
   SortByRange(d);
   for(int i = 0; i < 3; i++)
      PrintFormat("Number %d: %s with %.2f dollars", i + 1, TimeToString(d[i].time, TIME_DATE), d[i].range);
  }
