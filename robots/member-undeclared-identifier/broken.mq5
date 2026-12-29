//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'OpenBuy'
//| MetaEditor says: error 152: '0.10' - some operator expected
//| https://joshautomated.com/mql5-errors/member-undeclared-identifier
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.OpenBuy(0.10);
  }
