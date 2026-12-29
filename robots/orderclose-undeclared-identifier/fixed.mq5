//+------------------------------------------------------------------+
//| The same robot, mended.
//| Close a trade with trade.PositionClose(ticket). The price and
//| the lots are looked up for you.
//| https://joshautomated.com/mql5-errors/orderclose-undeclared-identifier
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket > 0 && PositionGetString(POSITION_SYMBOL) == _Symbol)
         trade.PositionClose(ticket);
     }
  }
