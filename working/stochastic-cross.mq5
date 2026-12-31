// Stochastic cross below 20 or above 80. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/stochastic-cross
int sto = INVALID_HANDLE;

int OnInit()
  {
   sto = iStochastic(_Symbol, _Period, 14, 3, 3, MODE_SMA, STO_LOWHIGH);
   return(sto == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   double k[], d[];
   if(CopyBuffer(sto, 0, 1, 2, k) != 2 || CopyBuffer(sto, 1, 1, 2, d) != 2)
      return;
   if(k[0] < 20 && k[0] <= d[0] && k[1] > d[1])
      PrintFormat("Crossed up at %.1f", k[1]);
   if(k[0] > 80 && k[0] >= d[0] && k[1] < d[1])
      PrintFormat("Crossed down at %.1f", k[1]);
  }
