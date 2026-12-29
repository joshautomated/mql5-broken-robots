//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: failed market buy 0.001 XAUUSD [Invalid volume]
//| MetaTrader says: CTrade::OrderSend: market buy 0.00 XAUUSD [invalid volume]
//| https://joshautomated.com/mql5-errors/invalid-volume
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
   trade.Buy(0.001, _Symbol, ask);
  }
