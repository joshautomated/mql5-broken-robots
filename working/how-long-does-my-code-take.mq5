// Measure how long your code takes. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/how-long-does-my-code-take
double Work()
  {
   double sum = 0;
   for(int i = 1; i <= 100; i++)
      sum += iClose(_Symbol, _Period, i);
   return(sum / 100);
  }

void OnTick()
  {
   static bool told = false;
   if(told)
      return;
   told = true;
   double x = 0;
   ulong from = GetMicrosecondCount();
   for(int i = 0; i < 1000; i++)
      x = Work();
   ulong took = GetMicrosecondCount() - from;
   PrintFormat("1000 times, result %.2f, faster than a second: %s", x, took < 1000000 ? "yes" : "no");
  }
