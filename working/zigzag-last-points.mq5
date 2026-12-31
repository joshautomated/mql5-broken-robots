// Last points of the ZigZag, with iCustom. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/zigzag-last-points
int zz = INVALID_HANDLE;

int OnInit()
  {
   zz = iCustom(_Symbol, _Period, "Examples\\ZigZag", 12, 5, 3);   // name, then its inputs in order
   if(zz == INVALID_HANDLE)
      PrintFormat("Not loaded, error %d", GetLastError());
   return(zz == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);

   double v[];
   ArraySetAsSeries(v, true);                    // [0] is the newest candle now
   int n = CopyBuffer(zz, 0, 0, 300, v);
   double found[3];
   int k = 0;
   for(int i = 0; i < n && k < 3; i++)
      if(v[i] != 0 && v[i] != EMPTY_VALUE)
         found[k++] = v[i];
   if(k == 3)
      PrintFormat("Newest corner %.2f, before it %.2f and %.2f", found[0], found[1], found[2]);
  }
