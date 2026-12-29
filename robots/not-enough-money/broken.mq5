//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: not enough money [market buy 50 XAUUSD]
//| MetaTrader says: failed market buy 50 XAUUSD [No money]
//| MetaTrader says: CTrade::OrderSend: market buy 50.00 XAUUSD [not enough money]
//| https://joshautomated.com/mql5-errors/not-enough-money
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   static bool sent = false;
   if(sent)
      return;
   sent = true;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   trade.Buy(50.0, _Symbol, ask);
  }
