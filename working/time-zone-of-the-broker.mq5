// Which time zone does my broker use. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/time-zone-of-the-broker
input double ShiftInTester = 2;                                     // hours, because the tester does not know it

double BrokerShift()
  {
   if(MQLInfoInteger(MQL_TESTER))
      return(ShiftInTester);
   return(MathRound((TimeTradeServer() - TimeGMT()) / 1800.0) / 2);
  }

void OnTick()
  {
   static bool told = false;
   if(told)
      return;
   told = true;
   datetime utc = TimeCurrent() - (int)(BrokerShift() * 3600);
   PrintFormat("What the tester says by itself: %.1f hours", (TimeTradeServer() - TimeGMT()) / 3600.0);
   PrintFormat("Broker %s, UTC %s", TimeToString(TimeCurrent()), TimeToString(utc));
  }
