//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: not enough money [market buy 0.01 XAUUSD]
//| MetaTrader says: failed market buy 0.01 XAUUSD [No money]
//| MetaTrader says: CTrade::OrderSend: market buy 0.01 XAUUSD [not enough money]
//| https://joshautomated.com/mql5-errors/ea-opens-too-many-trades
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(iClose(_Symbol, _Period, 1) > iOpen(_Symbol, _Period, 1))
      trade.Buy(0.01);
  }
