// Is the robot in the tester or on a chart. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/is-this-a-backtest
int OnInit()
  {
   bool tester = MQLInfoInteger(MQL_TESTER), optimising = MQLInfoInteger(MQL_OPTIMIZATION), watching = MQLInfoInteger(MQL_VISUAL_MODE);
   if(!optimising)
     {
      PrintFormat("In the tester: %s", tester ? "yes" : "no");
      PrintFormat("With a chart to watch: %s", watching ? "yes" : "no");
     }
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
