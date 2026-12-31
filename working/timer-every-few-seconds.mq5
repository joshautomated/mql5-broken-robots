// Do something every few seconds. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/timer-every-few-seconds
input int Seconds = 30;

int OnInit()
  {
   return(EventSetTimer(Seconds) ? INIT_SUCCEEDED : INIT_FAILED);
  }

void OnDeinit(const int reason)
  {
   EventKillTimer();
  }

void OnTimer()
  {
   static int n = 0;
   n++;
   if(n <= 3)
      PrintFormat("Call %d of the timer at %s", n, TimeToString(TimeTradeServer(), TIME_SECONDS));
  }

void OnTick()
  {
  }
