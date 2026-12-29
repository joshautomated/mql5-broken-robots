//+------------------------------------------------------------------+
//| The same robot, mended.
//| The star in CTrade *trade makes a pointer to nothing. Create the
//| object with new, or leave the star out.
//| https://joshautomated.com/mql5-errors/invalid-pointer-access
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade *trade;

int OnInit()
  {
   trade = new CTrade;
   return(INIT_SUCCEEDED);
  }

void OnDeinit(const int reason)
  {
   delete trade;
  }

void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.Buy(0.10);
  }
